# == Class: journald
#
# configure journald
#
#
class journald (
  Boolean  $storage_persistant     = $::journald::params::storage_persistant,
  Boolean  $forward_to_syslog      = $::journald::params::forward_to_syslog,
  Boolean  $compress               = $::journald::params::compress,
  String   $max_file_sec           = $::journald::params::max_file_sec,
  String   $journald_storage_group = $::journald::params::journald_storage_group,
) inherits journald::params {

  contain journald::configure
}
