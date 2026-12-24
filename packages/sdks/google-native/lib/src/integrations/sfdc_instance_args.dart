// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_integrations_v1alpha_sfdc_instance_args_doc}
/// The set of arguments for SfdcInstance.
/// {@endtemplate}
/// {@macro pulumi_integrations_v1alpha_sfdc_instance_args_doc}
class const SfdcInstanceArgs({
  /// A list of AuthConfigs that can be tried to open the channel to SFDC
  final pulumi.Input<List<String>?>? authConfigId,

  /// A description of the sfdc instance.
  final pulumi.Input<String?>? description,

  /// User selected unique name/alias to easily reference an instance.
  final pulumi.Input<String?>? displayName,
  final pulumi.Input<String?>? location,

  /// Resource name of the SFDC instance projects/{project}/locations/{location}/sfdcInstances/{sfdcInstance}.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> productId,
  final pulumi.Input<String?>? project,

  /// URL used for API calls after authentication (the login authority is configured within the referenced AuthConfig).
  final pulumi.Input<String?>? serviceAuthority,

  /// The SFDC Org Id. This is defined in salesforce.
  final pulumi.Input<String?>? sfdcOrgId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfigId': ?authConfigId,
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'productId': productId,
      'project': ?project,
      'serviceAuthority': ?serviceAuthority,
      'sfdcOrgId': ?sfdcOrgId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfigId: pulumi.decodeOptionalInput(
        map['authConfigId'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceAuthority: pulumi.decodeOptionalInput(
        map['serviceAuthority'],
        pulumi.decodeString,
      ),
      sfdcOrgId: pulumi.decodeOptionalInput(
        map['sfdcOrgId'],
        pulumi.decodeString,
      ),
    );
  }
}
