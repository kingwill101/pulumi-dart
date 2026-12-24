// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_byoip_prefix_resources_get_byoip_prefix_resources_args_doc}
/// Arguments for getByoipPrefixResources.
/// {@endtemplate}
/// {@macro pulumi_index_get_byoip_prefix_resources_get_byoip_prefix_resources_args_doc}
class const GetByoipPrefixResourcesArgs({
  /// The UUID of the BYOIP prefix to list addresses from.
  required final pulumi.Input<String> byoipPrefixUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'byoipPrefixUuid': byoipPrefixUuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byoipPrefixUuid: pulumi.decodeInput(
        map['byoipPrefixUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
