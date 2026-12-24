// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_folder_rapid_cache_config_policy.dart';

class const ManagedFolderRapidCacheConfig({
  /// A map of rapid cache IDs to the corresponding RapidCachePolicy
  /// configurations for a managed folder.
  /// Structure is documented below.
  required final pulumi.Input<List<ManagedFolderRapidCacheConfigPolicy>>
  policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policies':
          pulumi.Input.mapInputValue<
            List<ManagedFolderRapidCacheConfigPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedFolderRapidCacheConfigPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedFolderRapidCacheConfigPolicy.fromMap,
        ),
      ),
    );
  }
}
