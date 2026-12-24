// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_get_cloud_connector_args_doc}
/// Arguments for getCloudConnector.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_get_cloud_connector_args_doc}
class const GetCloudConnectorArgs({
  /// Connector Name.
  required final pulumi.Input<String> connectorName,

  /// May be used to expand the collectionInfo property. By default, collectionInfo is not included.
  final pulumi.Input<String?>? expand,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectorName': connectorName, 'expand': ?expand};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorName: pulumi.decodeInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
    );
  }
}
