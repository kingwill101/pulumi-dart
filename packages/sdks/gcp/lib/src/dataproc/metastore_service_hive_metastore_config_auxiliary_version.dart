// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetastoreServiceHiveMetastoreConfigAuxiliaryVersion({
  /// A mapping of Hive metastore configuration key-value pairs to apply to the auxiliary Hive metastore (configured in hive-site.xml) in addition to the primary version's overrides.
  /// If keys are present in both the auxiliary version's overrides and the primary version's overrides, the value from the auxiliary version's overrides takes precedence.
  final pulumi.Input<Map<String, String>?>? configOverrides,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> key,

  /// The Hive metastore version of the auxiliary service. It must be less than the primary Hive metastore service's version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configOverrides': ?configOverrides,
      'key': key,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configOverrides: pulumi.decodeOptionalInput(
        map['configOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
