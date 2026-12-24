// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_access_policy.dart';

/// Cache security settings.
class const CacheSecuritySettings({
  /// NFS access policies defined for this cache.
  final pulumi.Input<List<NfsAccessPolicy>?>? accessPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<NfsAccessPolicy>,
            List<Map<String, dynamic>>
          >(
            accessPolicies,
            (value) =>
                pulumi.Input.encodeList<NfsAccessPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeOptionalInput(
        map['accessPolicies'],
        (value) => pulumi.decodeObjectList(value, NfsAccessPolicy.fromMap),
      ),
    );
  }
}
