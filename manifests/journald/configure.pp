# == Class:: journald::configure
#
# Configure journald
#
class journald::configure inherits ::journald {

  file { '/var/log/journal':
    ensure => directory,
    mode   => '2755',
    group  => "${journald::journald_storage_user}",
    notify => Service['systemd-journald'],
  }

  file { '/etc/systemd/journald.conf':
    ensure  => file,
    content => epp("${module_name}/journald/journald.conf.epp"),
    notify  => Service['systemd-journald'],
  }
}
