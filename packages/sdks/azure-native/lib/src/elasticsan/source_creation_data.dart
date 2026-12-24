// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data source used when creating the volume.
class const SourceCreationData({
  /// This enumerates the possible sources of a volume creation.
  final pulumi.Input<dynamic>? createSource,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final pulumi.Input<String?>? sourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createSource': ?createSource,
      'sourceId': ?sourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createSource: pulumi.decodeOptionalInput(
        map['createSource'],
        (value) => value,
      ),
      sourceId: pulumi.decodeOptionalInput(
        map['sourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
