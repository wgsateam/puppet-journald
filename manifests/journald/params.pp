# Class: journald::params
#
# @summary Default params for journald class
class journald::params {
  $storage_persistant     = true
  $forward_to_syslog      = true
  $compress               = true
  $max_file_sec           = '1day'
  $journald_storage_group = 'systemd-journal'
}
