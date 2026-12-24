// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_dynamic_parameter.dart';

/// Input properties used for looking up and filtering Environment resources.
class const EnvironmentState({
  /// Environment nicknames.
  final pulumi.Input<String?>? aliasesJson,

  /// Environment icon.
  final pulumi.Input<String?>? base64Image,

  /// MAX_NAME_LENGTH = 256
  /// Name of the contact for the environment.
  final pulumi.Input<String?>? contact,

  /// MAX_NAME_LENGTH = 256
  /// Email of the contact for the environment. Multiple emails can be sepereated with the `;` character.
  final pulumi.Input<String?>? contactEmails,

  /// MAX_NAME_LENGTH = 256
  /// Phone number of the contact for the environment.
  final pulumi.Input<String?>? contactPhone,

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
  final pulumi.Input<String?>? description,

  /// Name of the environment
  /// MAX_NAME_LENGTH = 256
  final pulumi.Input<String?>? displayName,

  /// Additional custom properties for enriching the environment.
  /// Structure is documented below.
  final pulumi.Input<List<EnvironmentDynamicParameter>?>? dynamicParameters,

  /// Id of the environment record.
  final pulumi.Input<String?>? environmentId,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? instance,

  /// URL of the environment. Used to route UI links to the correct SIEM instance
  /// when making cross-SecOps requests from SOAR.
  final pulumi.Input<String?>? instanceUri,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. The unique name(ID) of the Environment.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/environments/{environment}
  final pulumi.Input<String?>? name,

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
  final pulumi.Input<int?>? retentionDuration,

  /// The weight of the environment, enabling customers to control distribution
  /// of resources between the separate environments in a single instance of
  /// Chronicle SOAR.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasesJson': ?aliasesJson,
      'base64Image': ?base64Image,
      'contact': ?contact,
      'contactEmails': ?contactEmails,
      'contactPhone': ?contactPhone,
      'dataAccessScopesJson': ?dataAccessScopesJson,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'displayName': ?displayName,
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
      'environmentId': ?environmentId,
      'instance': ?instance,
      'instanceUri': ?instanceUri,
      'location': ?location,
      'name': ?name,
      'parallelInstance': ?parallelInstance,
      'project': ?project,
      'retentionDuration': ?retentionDuration,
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
      contact: pulumi.decodeOptionalInput(map['contact'], pulumi.decodeString),
      contactEmails: pulumi.decodeOptionalInput(
        map['contactEmails'],
        pulumi.decodeString,
      ),
      contactPhone: pulumi.decodeOptionalInput(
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      dynamicParameters: pulumi.decodeOptionalInput(
        map['dynamicParameters'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentDynamicParameter.fromMap),
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      instanceUri: pulumi.decodeOptionalInput(
        map['instanceUri'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parallelInstance: pulumi.decodeOptionalInput(
        map['parallelInstance'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      retentionDuration: pulumi.decodeOptionalInput(
        map['retentionDuration'],
        pulumi.decodeInt,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
