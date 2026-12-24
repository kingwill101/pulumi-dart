// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sysctl settings for Linux agent nodes.
class const SysctlConfigResponse({
  /// Sysctl setting fs.aio-max-nr.
  final pulumi.Input<int?>? fsAioMaxNr,

  /// Sysctl setting fs.file-max.
  final pulumi.Input<int?>? fsFileMax,

  /// Sysctl setting fs.inotify.max_user_watches.
  final pulumi.Input<int?>? fsInotifyMaxUserWatches,

  /// Sysctl setting fs.nr_open.
  final pulumi.Input<int?>? fsNrOpen,

  /// Sysctl setting kernel.threads-max.
  final pulumi.Input<int?>? kernelThreadsMax,

  /// Sysctl setting net.core.netdev_max_backlog.
  final pulumi.Input<int?>? netCoreNetdevMaxBacklog,

  /// Sysctl setting net.core.optmem_max.
  final pulumi.Input<int?>? netCoreOptmemMax,

  /// Sysctl setting net.core.rmem_default.
  final pulumi.Input<int?>? netCoreRmemDefault,

  /// Sysctl setting net.core.rmem_max.
  final pulumi.Input<int?>? netCoreRmemMax,

  /// Sysctl setting net.core.somaxconn.
  final pulumi.Input<int?>? netCoreSomaxconn,

  /// Sysctl setting net.core.wmem_default.
  final pulumi.Input<int?>? netCoreWmemDefault,

  /// Sysctl setting net.core.wmem_max.
  final pulumi.Input<int?>? netCoreWmemMax,

  /// Sysctl setting net.ipv4.ip_local_port_range.
  final pulumi.Input<String?>? netIpv4IpLocalPortRange,

  /// Sysctl setting net.ipv4.neigh.default.gc_thresh1.
  final pulumi.Input<int?>? netIpv4NeighDefaultGcThresh1,

  /// Sysctl setting net.ipv4.neigh.default.gc_thresh2.
  final pulumi.Input<int?>? netIpv4NeighDefaultGcThresh2,

  /// Sysctl setting net.ipv4.neigh.default.gc_thresh3.
  final pulumi.Input<int?>? netIpv4NeighDefaultGcThresh3,

  /// Sysctl setting net.ipv4.tcp_fin_timeout.
  final pulumi.Input<int?>? netIpv4TcpFinTimeout,

  /// Sysctl setting net.ipv4.tcp_keepalive_probes.
  final pulumi.Input<int?>? netIpv4TcpKeepaliveProbes,

  /// Sysctl setting net.ipv4.tcp_keepalive_time.
  final pulumi.Input<int?>? netIpv4TcpKeepaliveTime,

  /// Sysctl setting net.ipv4.tcp_max_syn_backlog.
  final pulumi.Input<int?>? netIpv4TcpMaxSynBacklog,

  /// Sysctl setting net.ipv4.tcp_max_tw_buckets.
  final pulumi.Input<int?>? netIpv4TcpMaxTwBuckets,

  /// Sysctl setting net.ipv4.tcp_tw_reuse.
  final pulumi.Input<bool?>? netIpv4TcpTwReuse,

  /// Sysctl setting net.ipv4.tcp_keepalive_intvl.
  final pulumi.Input<int?>? netIpv4TcpkeepaliveIntvl,

  /// Sysctl setting net.netfilter.nf_conntrack_buckets.
  final pulumi.Input<int?>? netNetfilterNfConntrackBuckets,

  /// Sysctl setting net.netfilter.nf_conntrack_max.
  final pulumi.Input<int?>? netNetfilterNfConntrackMax,

  /// Sysctl setting vm.max_map_count.
  final pulumi.Input<int?>? vmMaxMapCount,

  /// Sysctl setting vm.swappiness.
  final pulumi.Input<int?>? vmSwappiness,

  /// Sysctl setting vm.vfs_cache_pressure.
  final pulumi.Input<int?>? vmVfsCachePressure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fsAioMaxNr': ?fsAioMaxNr,
      'fsFileMax': ?fsFileMax,
      'fsInotifyMaxUserWatches': ?fsInotifyMaxUserWatches,
      'fsNrOpen': ?fsNrOpen,
      'kernelThreadsMax': ?kernelThreadsMax,
      'netCoreNetdevMaxBacklog': ?netCoreNetdevMaxBacklog,
      'netCoreOptmemMax': ?netCoreOptmemMax,
      'netCoreRmemDefault': ?netCoreRmemDefault,
      'netCoreRmemMax': ?netCoreRmemMax,
      'netCoreSomaxconn': ?netCoreSomaxconn,
      'netCoreWmemDefault': ?netCoreWmemDefault,
      'netCoreWmemMax': ?netCoreWmemMax,
      'netIpv4IpLocalPortRange': ?netIpv4IpLocalPortRange,
      'netIpv4NeighDefaultGcThresh1': ?netIpv4NeighDefaultGcThresh1,
      'netIpv4NeighDefaultGcThresh2': ?netIpv4NeighDefaultGcThresh2,
      'netIpv4NeighDefaultGcThresh3': ?netIpv4NeighDefaultGcThresh3,
      'netIpv4TcpFinTimeout': ?netIpv4TcpFinTimeout,
      'netIpv4TcpKeepaliveProbes': ?netIpv4TcpKeepaliveProbes,
      'netIpv4TcpKeepaliveTime': ?netIpv4TcpKeepaliveTime,
      'netIpv4TcpMaxSynBacklog': ?netIpv4TcpMaxSynBacklog,
      'netIpv4TcpMaxTwBuckets': ?netIpv4TcpMaxTwBuckets,
      'netIpv4TcpTwReuse': ?netIpv4TcpTwReuse,
      'netIpv4TcpkeepaliveIntvl': ?netIpv4TcpkeepaliveIntvl,
      'netNetfilterNfConntrackBuckets': ?netNetfilterNfConntrackBuckets,
      'netNetfilterNfConntrackMax': ?netNetfilterNfConntrackMax,
      'vmMaxMapCount': ?vmMaxMapCount,
      'vmSwappiness': ?vmSwappiness,
      'vmVfsCachePressure': ?vmVfsCachePressure,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fsAioMaxNr: pulumi.decodeOptionalInput(
        map['fsAioMaxNr'],
        pulumi.decodeInt,
      ),
      fsFileMax: pulumi.decodeOptionalInput(map['fsFileMax'], pulumi.decodeInt),
      fsInotifyMaxUserWatches: pulumi.decodeOptionalInput(
        map['fsInotifyMaxUserWatches'],
        pulumi.decodeInt,
      ),
      fsNrOpen: pulumi.decodeOptionalInput(map['fsNrOpen'], pulumi.decodeInt),
      kernelThreadsMax: pulumi.decodeOptionalInput(
        map['kernelThreadsMax'],
        pulumi.decodeInt,
      ),
      netCoreNetdevMaxBacklog: pulumi.decodeOptionalInput(
        map['netCoreNetdevMaxBacklog'],
        pulumi.decodeInt,
      ),
      netCoreOptmemMax: pulumi.decodeOptionalInput(
        map['netCoreOptmemMax'],
        pulumi.decodeInt,
      ),
      netCoreRmemDefault: pulumi.decodeOptionalInput(
        map['netCoreRmemDefault'],
        pulumi.decodeInt,
      ),
      netCoreRmemMax: pulumi.decodeOptionalInput(
        map['netCoreRmemMax'],
        pulumi.decodeInt,
      ),
      netCoreSomaxconn: pulumi.decodeOptionalInput(
        map['netCoreSomaxconn'],
        pulumi.decodeInt,
      ),
      netCoreWmemDefault: pulumi.decodeOptionalInput(
        map['netCoreWmemDefault'],
        pulumi.decodeInt,
      ),
      netCoreWmemMax: pulumi.decodeOptionalInput(
        map['netCoreWmemMax'],
        pulumi.decodeInt,
      ),
      netIpv4IpLocalPortRange: pulumi.decodeOptionalInput(
        map['netIpv4IpLocalPortRange'],
        pulumi.decodeString,
      ),
      netIpv4NeighDefaultGcThresh1: pulumi.decodeOptionalInput(
        map['netIpv4NeighDefaultGcThresh1'],
        pulumi.decodeInt,
      ),
      netIpv4NeighDefaultGcThresh2: pulumi.decodeOptionalInput(
        map['netIpv4NeighDefaultGcThresh2'],
        pulumi.decodeInt,
      ),
      netIpv4NeighDefaultGcThresh3: pulumi.decodeOptionalInput(
        map['netIpv4NeighDefaultGcThresh3'],
        pulumi.decodeInt,
      ),
      netIpv4TcpFinTimeout: pulumi.decodeOptionalInput(
        map['netIpv4TcpFinTimeout'],
        pulumi.decodeInt,
      ),
      netIpv4TcpKeepaliveProbes: pulumi.decodeOptionalInput(
        map['netIpv4TcpKeepaliveProbes'],
        pulumi.decodeInt,
      ),
      netIpv4TcpKeepaliveTime: pulumi.decodeOptionalInput(
        map['netIpv4TcpKeepaliveTime'],
        pulumi.decodeInt,
      ),
      netIpv4TcpMaxSynBacklog: pulumi.decodeOptionalInput(
        map['netIpv4TcpMaxSynBacklog'],
        pulumi.decodeInt,
      ),
      netIpv4TcpMaxTwBuckets: pulumi.decodeOptionalInput(
        map['netIpv4TcpMaxTwBuckets'],
        pulumi.decodeInt,
      ),
      netIpv4TcpTwReuse: pulumi.decodeOptionalInput(
        map['netIpv4TcpTwReuse'],
        pulumi.decodeBool,
      ),
      netIpv4TcpkeepaliveIntvl: pulumi.decodeOptionalInput(
        map['netIpv4TcpkeepaliveIntvl'],
        pulumi.decodeInt,
      ),
      netNetfilterNfConntrackBuckets: pulumi.decodeOptionalInput(
        map['netNetfilterNfConntrackBuckets'],
        pulumi.decodeInt,
      ),
      netNetfilterNfConntrackMax: pulumi.decodeOptionalInput(
        map['netNetfilterNfConntrackMax'],
        pulumi.decodeInt,
      ),
      vmMaxMapCount: pulumi.decodeOptionalInput(
        map['vmMaxMapCount'],
        pulumi.decodeInt,
      ),
      vmSwappiness: pulumi.decodeOptionalInput(
        map['vmSwappiness'],
        pulumi.decodeInt,
      ),
      vmVfsCachePressure: pulumi.decodeOptionalInput(
        map['vmVfsCachePressure'],
        pulumi.decodeInt,
      ),
    );
  }
}
