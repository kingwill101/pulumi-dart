// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_security_connector_args_doc}
/// The set of arguments for SecurityConnector.
/// {@endtemplate}
/// {@macro pulumi_security_security_connector_args_doc}
class const SecurityConnectorArgs({
  /// The security connector environment data.
  final pulumi.Input<dynamic>? environmentData,

  /// The multi cloud resource's cloud name.
  final pulumi.Input<dynamic>? environmentName,

  /// The multi cloud resource identifier (account id in case of AWS connector, project number in case of GCP connector).
  final pulumi.Input<String?>? hierarchyIdentifier,

  /// Kind of the resource
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// A collection of offerings for the security connector.
  final pulumi.Input<List<dynamic>?>? offerings,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The security connector name.
  final pulumi.Input<String?>? securityConnectorName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentData': ?environmentData,
      'environmentName': ?environmentName,
      'hierarchyIdentifier': ?hierarchyIdentifier,
      'kind': ?kind,
      'location': ?location,
      'offerings': ?offerings,
      'resourceGroupName': resourceGroupName,
      'securityConnectorName': ?securityConnectorName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentData: pulumi.decodeOptionalInput(
        map['environmentData'],
        (value) => value,
      ),
      environmentName: pulumi.decodeOptionalInput(
        map['environmentName'],
        (value) => value,
      ),
      hierarchyIdentifier: pulumi.decodeOptionalInput(
        map['hierarchyIdentifier'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      offerings: pulumi.decodeOptionalInput(
        map['offerings'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityConnectorName: pulumi.decodeOptionalInput(
        map['securityConnectorName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
