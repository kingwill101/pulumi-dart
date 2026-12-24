// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_dynamic_parameter.dart';

/// {@template pulumi_chronicle_environment_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_chronicle_environment_environment_args_doc}
class const EnvironmentArgs({
  /// Environment nicknames.
  final pulumi.Input<String?>? aliasesJson,

  /// Environment icon.
  final pulumi.Input<String?>? base64Image,

  /// MAX_NAME_LENGTH = 256
  /// Name of the contact for the environment.
  required final pulumi.Input<String> contact,

  /// MAX_NAME_LENGTH = 256
  /// Email of the contact for the environment. Multiple emails can be sepereated with the `;` character.
  required final pulumi.Input<String> contactEmails,

  /// MAX_NAME_LENGTH = 256
  /// Phone number of the contact for the environment.
  required final pulumi.Input<String> contactPhone,

  /// data access scopes.
  final pulumi.Input<String?>? dataAccessScopesJson,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether Terraform will be prevented from destroying the environment. Deleting an environment will remove all its data and all playbooks, environments, integrations instances, reports and agents related to the environment. Once you delete an environment, it cannot be reversed. Deleting environments via terraform destroy or pulumi up will only succeed if this field is false in the Terraform state.
  final pulumi.Input<bool?>? deletionProtection,

  /// MAX_NAME_LENGTH = 256
  /// Description of the environment.
  required final pulumi.Input<String> description,

  /// Name of the environment
  /// MAX_NAME_LENGTH = 256
  required final pulumi.Input<String> displayName,

  /// Additional custom properties for enriching the environment.
  /// Structure is documented below.
  final pulumi.Input<List<EnvironmentDynamicParameter>?>? dynamicParameters,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> instance,

  /// URL of the environment. Used to route UI links to the correct SIEM instance
  /// when making cross-SecOps requests from SOAR.
  final pulumi.Input<String?>? instanceUri,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The optional parallel SIEM instance used as a data source. Used to route
  /// API requests to the correct SIEM instance when making cross-SecOps requests
  /// from SOAR. For most customers, this is not required, since the parent
  /// instance is used as the data source by default.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}
  final pulumi.Input<String?>? parallelInstance,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Environment data retention in months.
  required final pulumi.Input<int> retentionDuration,

  /// The weight of the environment, enabling customers to control distribution
  /// of resources between the separate environments in a single instance of
  /// Chronicle SOAR.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasesJson': ?aliasesJson,
      'base64Image': ?base64Image,
      'contact': contact,
      'contactEmails': contactEmails,
      'contactPhone': contactPhone,
      'dataAccessScopesJson': ?dataAccessScopesJson,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': description,
      'displayName': displayName,
      'dynamicParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentDynamicParameter>,
            List<Map<String, dynamic>>
          >(
            dynamicParameters,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentDynamicParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instance': instance,
      'instanceUri': ?instanceUri,
      'location': location,
      'parallelInstance': ?parallelInstance,
      'project': ?project,
      'retentionDuration': retentionDuration,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasesJson: pulumi.decodeOptionalInput(
        map['aliasesJson'],
        pulumi.decodeString,
      ),
      base64Image: pulumi.decodeOptionalInput(
        map['base64Image'],
        pulumi.decodeString,
      ),
      contact: pulumi.decodeInput(map['contact'], pulumi.decodeString),
      contactEmails: pulumi.decodeInput(
        map['contactEmails'],
        pulumi.decodeString,
      ),
      contactPhone: pulumi.decodeInput(
        map['contactPhone'],
        pulumi.decodeString,
      ),
      dataAccessScopesJson: pulumi.decodeOptionalInput(
        map['dataAccessScopesJson'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      dynamicParameters: pulumi.decodeOptionalInput(
        map['dynamicParameters'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentDynamicParameter.fromMap),
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      instanceUri: pulumi.decodeOptionalInput(
        map['instanceUri'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parallelInstance: pulumi.decodeOptionalInput(
        map['parallelInstance'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      retentionDuration: pulumi.decodeInput(
        map['retentionDuration'],
        pulumi.decodeInt,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
