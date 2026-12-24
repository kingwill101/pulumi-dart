// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LocationHdfsQopConfiguration({
  /// The data transfer protection setting configured on the HDFS cluster. This setting corresponds to your dfs.data.transfer.protection setting in the hdfs-site.xml file on your Hadoop cluster. Valid values are `DISABLED`, `AUTHENTICATION`, `INTEGRITY` and `PRIVACY`.
  final pulumi.Input<String?>? dataTransferProtection,

  /// The RPC protection setting configured on the HDFS cluster. This setting corresponds to your hadoop.rpc.protection setting in your core-site.xml file on your Hadoop cluster. Valid values are `DISABLED`, `AUTHENTICATION`, `INTEGRITY` and `PRIVACY`.
  final pulumi.Input<String?>? rpcProtection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTransferProtection': ?dataTransferProtection,
      'rpcProtection': ?rpcProtection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataTransferProtection: pulumi.decodeOptionalInput(
        map['dataTransferProtection'],
        pulumi.decodeString,
      ),
      rpcProtection: pulumi.decodeOptionalInput(
        map['rpcProtection'],
        pulumi.decodeString,
      ),
    );
  }
}
