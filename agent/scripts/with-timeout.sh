#!/usr/bin/env bash
# Run a command with a time limit. macOS has no `timeout` command, so this stands in for it.
# Usage: scripts/with-timeout.sh <seconds> <command> [args...]
# Exits with the command's own code, or 124 if it ran out of time. When time runs out, it
# also stops anything the command started (a hung browser, for example).
set -eu
[ $# -ge 2 ] || { echo "Usage: with-timeout.sh <seconds> <command> [args...]" >&2; exit 2; }
exec perl -MPOSIX=setpgid -e '
  my $limit = shift @ARGV;
  my $pid = fork();
  die "fork failed: $!\n" unless defined $pid;
  if ($pid == 0) { setpgid(0, 0); exec { $ARGV[0] } @ARGV; warn "cannot run $ARGV[0]: $!\n"; POSIX::_exit(127); }
  setpgid($pid, $pid);
  my $stop = sub { my $code = shift; kill "TERM", -$pid; for (1..30) { waitpid($pid, POSIX::WNOHANG()); last unless kill 0, -$pid; select(undef, undef, undef, 0.1); } kill "KILL", -$pid; exit $code; };
  $SIG{ALRM} = sub { $SIG{ALRM} = "IGNORE"; warn "Timed out after ${limit}s: $ARGV[0]\n"; $stop->(124); };
  $SIG{INT}  = sub { $stop->(130); };
  $SIG{TERM} = sub { $stop->(143); };
  alarm $limit;
  waitpid($pid, 0);
  exit($? & 127 ? 128 + ($? & 127) : $? >> 8);
' "$@"
