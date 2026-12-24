// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterDefaultNodePoolLinuxOsConfigSysctlConfig({
  /// The sysctl setting fs.aio-max-nr. Must be between `65536` and `6553500`.
  final pulumi.Input<int?>? fsAioMaxNr,

  /// The sysctl setting fs.file-max. Must be between `8192` and `12000500`.
  final pulumi.Input<int?>? fsFileMax,

  /// The sysctl setting fs.inotify.max_user_watches. Must be between `781250` and `2097152`.
  final pulumi.Input<int?>? fsInotifyMaxUserWatches,

  /// The sysctl setting fs.nr_open. Must be between `8192` and `20000500`.
  final pulumi.Input<int?>? fsNrOpen,

  /// The sysctl setting kernel.threads-max. Must be between `20` and `513785`.
  final pulumi.Input<int?>? kernelThreadsMax,

  /// The sysctl setting net.core.netdev_max_backlog. Must be between `1000` and `3240000`.
  final pulumi.Input<int?>? netCoreNetdevMaxBacklog,

  /// The sysctl setting net.core.optmem_max. Must be between `20480` and `4194304`.
  final pulumi.Input<int?>? netCoreOptmemMax,

  /// The sysctl setting net.core.rmem_default. Must be between `212992` and `134217728`.
  final pulumi.Input<int?>? netCoreRmemDefault,

  /// The sysctl setting net.core.rmem_max. Must be between `212992` and `134217728`.
  final pulumi.Input<int?>? netCoreRmemMax,

  /// The sysctl setting net.core.somaxconn. Must be between `4096` and `3240000`.
  final pulumi.Input<int?>? netCoreSomaxconn,

  /// The sysctl setting net.core.wmem_default. Must be between `212992` and `134217728`.
  final pulumi.Input<int?>? netCoreWmemDefault,

  /// The sysctl setting net.core.wmem_max. Must be between `212992` and `134217728`.
  final pulumi.Input<int?>? netCoreWmemMax,

  /// The sysctl setting net.ipv4.ip_local_port_range max value. Must be between `32768` and `65535`.
  final pulumi.Input<int?>? netIpv4IpLocalPortRangeMax,

  /// The sysctl setting net.ipv4.ip_local_port_range min value. Must be between `1024` and `60999`.
  final pulumi.Input<int?>? netIpv4IpLocalPortRangeMin,

  /// The sysctl setting net.ipv4.neigh.default.gc_thresh1. Must be between `128` and `80000`.
  final pulumi.Input<int?>? netIpv4NeighDefaultGcThresh1,

  /// The sysctl setting net.ipv4.neigh.default.gc_thresh2. Must be between `512` and `90000`.
  final pulumi.Input<int?>? netIpv4NeighDefaultGcThresh2,

  /// The sysctl setting net.ipv4.neigh.default.gc_thresh3. Must be between `1024` and `100000`.
  final pulumi.Input<int?>? netIpv4NeighDefaultGcThresh3,

  /// The sysctl setting net.ipv4.tcp_fin_timeout. Must be between `5` and `120`.
  final pulumi.Input<int?>? netIpv4TcpFinTimeout,

  /// The sysctl setting net.ipv4.tcp_keepalive_intvl. Must be between `10` and `90`.
  final pulumi.Input<int?>? netIpv4TcpKeepaliveIntvl,

  /// The sysctl setting net.ipv4.tcp_keepalive_probes. Must be between `1` and `15`.
  final pulumi.Input<int?>? netIpv4TcpKeepaliveProbes,

  /// The sysctl setting net.ipv4.tcp_keepalive_time. Must be between `30` and `432000`.
  final pulumi.Input<int?>? netIpv4TcpKeepaliveTime,

  /// The sysctl setting net.ipv4.tcp_max_syn_backlog. Must be between `128` and `3240000`.
  final pulumi.Input<int?>? netIpv4TcpMaxSynBacklog,

  /// The sysctl setting net.ipv4.tcp_max_tw_buckets. Must be between `8000` and `1440000`.
  final pulumi.Input<int?>? netIpv4TcpMaxTwBuckets,

  /// The sysctl setting net.ipv4.tcp_tw_reuse.
  final pulumi.Input<bool?>? netIpv4TcpTwReuse,

  /// The sysctl setting net.netfilter.nf_conntrack_buckets. Must be between `65536` and `524288`.
  final pulumi.Input<int?>? netNetfilterNfConntrackBuckets,

  /// The sysctl setting net.netfilter.nf_conntrack_max. Must be between `131072` and `2097152`.
  final pulumi.Input<int?>? netNetfilterNfConntrackMax,

  /// The sysctl setting vm.max_map_count. Must be between `65530` and `262144`.
  final pulumi.Input<int?>? vmMaxMapCount,

  /// The sysctl setting vm.swappiness. Must be between `0` and `100`.
  final pulumi.Input<int?>? vmSwappiness,

  /// The sysctl setting vm.vfs_cache_pressure. Must be between `0` and `100`.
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
      'netIpv4IpLocalPortRangeMax': ?netIpv4IpLocalPortRangeMax,
      'netIpv4IpLocalPortRangeMin': ?netIpv4IpLocalPortRangeMin,
      'netIpv4NeighDefaultGcThresh1': ?netIpv4NeighDefaultGcThresh1,
      'netIpv4NeighDefaultGcThresh2': ?netIpv4NeighDefaultGcThresh2,
      'netIpv4NeighDefaultGcThresh3': ?netIpv4NeighDefaultGcThresh3,
      'netIpv4TcpFinTimeout': ?netIpv4TcpFinTimeout,
      'netIpv4TcpKeepaliveIntvl': ?netIpv4TcpKeepaliveIntvl,
      'netIpv4TcpKeepaliveProbes': ?netIpv4TcpKeepaliveProbes,
      'netIpv4TcpKeepaliveTime': ?netIpv4TcpKeepaliveTime,
      'netIpv4TcpMaxSynBacklog': ?netIpv4TcpMaxSynBacklog,
      'netIpv4TcpMaxTwBuckets': ?netIpv4TcpMaxTwBuckets,
      'netIpv4TcpTwReuse': ?netIpv4TcpTwReuse,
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
      netIpv4IpLocalPortRangeMax: pulumi.decodeOptionalInput(
        map['netIpv4IpLocalPortRangeMax'],
        pulumi.decodeInt,
      ),
      netIpv4IpLocalPortRangeMin: pulumi.decodeOptionalInput(
        map['netIpv4IpLocalPortRangeMin'],
        pulumi.decodeInt,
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
      netIpv4TcpKeepaliveIntvl: pulumi.decodeOptionalInput(
        map['netIpv4TcpKeepaliveIntvl'],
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
