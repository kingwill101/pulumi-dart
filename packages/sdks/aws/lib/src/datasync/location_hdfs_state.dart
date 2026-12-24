// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_hdfs_name_node.dart';
import 'location_hdfs_qop_configuration.dart';

/// Input properties used for looking up and filtering LocationHdfs resources.
class const LocationHdfsState({
  /// A list of DataSync Agent ARNs with which this location will be associated.
  final pulumi.Input<List<String>?>? agentArns,

  /// ARN of the DataSync Location.
  final pulumi.Input<String?>? arn,

  /// The type of authentication used to determine the identity of the user. Valid values are `SIMPLE` and `KERBEROS`.
  final pulumi.Input<String?>? authenticationType,

  /// The size of data blocks to write into the HDFS cluster. The block size must be a multiple of 512 bytes. The default block size is 128 mebibytes (MiB).
  final pulumi.Input<int?>? blockSize,

  /// The Kerberos key table (keytab) that contains mappings between the defined Kerberos principal and the encrypted keys. Use `kerberosKeytabBase64` instead whenever the value is not a valid UTF-8 string. If `KERBEROS` is specified for `authenticationType`, this parameter (or `kerberosKeytabBase64`) is required.
  final pulumi.Input<String?>? kerberosKeytab,

  /// Use instead of `kerberosKeytab` to pass base64-encoded binary data directly. If `KERBEROS` is specified for `authenticationType`, this parameter (or `kerberosKeytab`) is required.
  final pulumi.Input<String?>? kerberosKeytabBase64,

  /// The krb5.conf file that contains the Kerberos configuration information. Use `kerberosKrb5ConfBase64` instead whenever the value is not a valid UTF-8 string. If `KERBEROS` is specified for `authenticationType`, this parameter (or `kerberosKrb5ConfBase64`) is required.
  final pulumi.Input<String?>? kerberosKrb5Conf,

  /// Use instead of `kerberosKrb5Conf` to pass base64-encoded binary data directly. If `KERBEROS` is specified for `authenticationType`, this parameter (or `kerberosKrb5Conf`) is required.
  final pulumi.Input<String?>? kerberosKrb5ConfBase64,

  /// The Kerberos principal with access to the files and folders on the HDFS cluster. If `KERBEROS` is specified for `authenticationType`, this parameter is required.
  final pulumi.Input<String?>? kerberosPrincipal,

  /// The URI of the HDFS cluster's Key Management Server (KMS).
  final pulumi.Input<String?>? kmsKeyProviderUri,

  /// The NameNode that manages the HDFS namespace. The NameNode performs operations such as opening, closing, and renaming files and directories. The NameNode contains the information to map blocks of data to the DataNodes. You can use only one NameNode. See configuration below.
  final pulumi.Input<List<LocationHdfsNameNode>?>? nameNodes,

  /// The Quality of Protection (QOP) configuration specifies the Remote Procedure Call (RPC) and data transfer protection settings configured on the Hadoop Distributed File System (HDFS) cluster. If `qopConfiguration` isn't specified, `rpcProtection` and `dataTransferProtection` default to `PRIVACY`. If you set RpcProtection or DataTransferProtection, the other parameter assumes the same value.  See configuration below.
  final pulumi.Input<LocationHdfsQopConfiguration?>? qopConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The number of DataNodes to replicate the data to when writing to the HDFS cluster. By default, data is replicated to three DataNodes.
  final pulumi.Input<int?>? replicationFactor,

  /// The user name used to identify the client on the host operating system. If `SIMPLE` is specified for `authenticationType`, this parameter is required.
  final pulumi.Input<String?>? simpleUser,

  /// A subdirectory in the HDFS cluster. This subdirectory is used to read data from or write data to the HDFS cluster. If the subdirectory isn't specified, it will default to /.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentArns': ?agentArns,
      'arn': ?arn,
      'authenticationType': ?authenticationType,
      'blockSize': ?blockSize,
      'kerberosKeytab': ?kerberosKeytab,
      'kerberosKeytabBase64': ?kerberosKeytabBase64,
      'kerberosKrb5Conf': ?kerberosKrb5Conf,
      'kerberosKrb5ConfBase64': ?kerberosKrb5ConfBase64,
      'kerberosPrincipal': ?kerberosPrincipal,
      'kmsKeyProviderUri': ?kmsKeyProviderUri,
      'nameNodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<LocationHdfsNameNode>,
            List<Map<String, dynamic>>
          >(
            nameNodes,
            (value) =>
                pulumi.Input.encodeList<
                  LocationHdfsNameNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'qopConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LocationHdfsQopConfiguration,
            Map<String, dynamic>
          >(qopConfiguration, (value) => value.toMap()),
      'region': ?region,
      'replicationFactor': ?replicationFactor,
      'simpleUser': ?simpleUser,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentArns: pulumi.decodeOptionalInput(
        map['agentArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      blockSize: pulumi.decodeOptionalInput(map['blockSize'], pulumi.decodeInt),
      kerberosKeytab: pulumi.decodeOptionalInput(
        map['kerberosKeytab'],
        pulumi.decodeString,
      ),
      kerberosKeytabBase64: pulumi.decodeOptionalInput(
        map['kerberosKeytabBase64'],
        pulumi.decodeString,
      ),
      kerberosKrb5Conf: pulumi.decodeOptionalInput(
        map['kerberosKrb5Conf'],
        pulumi.decodeString,
      ),
      kerberosKrb5ConfBase64: pulumi.decodeOptionalInput(
        map['kerberosKrb5ConfBase64'],
        pulumi.decodeString,
      ),
      kerberosPrincipal: pulumi.decodeOptionalInput(
        map['kerberosPrincipal'],
        pulumi.decodeString,
      ),
      kmsKeyProviderUri: pulumi.decodeOptionalInput(
        map['kmsKeyProviderUri'],
        pulumi.decodeString,
      ),
      nameNodes: pulumi.decodeOptionalInput(
        map['nameNodes'],
        (value) => pulumi.decodeObjectList(value, LocationHdfsNameNode.fromMap),
      ),
      qopConfiguration: pulumi.decodeOptionalObjectInput(
        map['qopConfiguration'],
        LocationHdfsQopConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationFactor: pulumi.decodeOptionalInput(
        map['replicationFactor'],
        pulumi.decodeInt,
      ),
      simpleUser: pulumi.decodeOptionalInput(
        map['simpleUser'],
        pulumi.decodeString,
      ),
      subdirectory: pulumi.decodeOptionalInput(
        map['subdirectory'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
