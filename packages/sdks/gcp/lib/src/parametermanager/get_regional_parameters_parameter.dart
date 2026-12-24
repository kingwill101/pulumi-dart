// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regional_parameters_parameter_policy_member.dart';

class const GetRegionalParametersParameter({
  /// The time at which the regional parameter was created.
  required final pulumi.Input<String> createTime,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
  required final pulumi.Input<Map<String, String>> effectiveLabels,

  /// The format type of the regional parameter.
  required final pulumi.Input<String> format,

  /// The resource name of the Cloud KMS CryptoKey used to encrypt regional parameter version payload. Format `projects/{{project}}/locations/{{location}}/keyRings/{{key_ring}}/cryptoKeys/{{crypto_key}}`
  required final pulumi.Input<String> kmsKey,

  /// The labels assigned to the regional parameter.
  required final pulumi.Input<Map<String, String>> labels,

  /// The location of regional parameter.
  required final pulumi.Input<String> location,

  /// The resource name of the regional parameter. Format: `projects/{{project}}/locations/{{location}}/parameters/{{parameter_id}}`
  required final pulumi.Input<String> name,

  /// The unique name of the resource.
  required final pulumi.Input<String> parameterId,

  /// An object containing a unique resource identity tied to the regional parameter. Structure is documented below.
  required final pulumi.Input<List<GetRegionalParametersParameterPolicyMember>>
  policyMembers,

  /// The ID of the project.
  required final pulumi.Input<String> project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  required final pulumi.Input<Map<String, String>> pulumiLabels,

  /// A map of resource manager tags.
  /// Resource manager tag keys and values have the same definition as resource manager tags.
  /// Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/{tag_value_id}.
  required final pulumi.Input<Map<String, String>> tags,

  /// The time at which the regional parameter was updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'deletionPolicy': deletionPolicy,
      'effectiveLabels': effectiveLabels,
      'format': format,
      'kmsKey': kmsKey,
      'labels': labels,
      'location': location,
      'name': name,
      'parameterId': parameterId,
      'policyMembers':
          pulumi.Input.mapInputValue<
            List<GetRegionalParametersParameterPolicyMember>,
            List<Map<String, dynamic>>
          >(
            policyMembers,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionalParametersParameterPolicyMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': project,
      'pulumiLabels': pulumiLabels,
      'tags': tags,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameterId: pulumi.decodeInput(map['parameterId'], pulumi.decodeString),
      policyMembers: pulumi.decodeInput(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalParametersParameterPolicyMember.fromMap,
        ),
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
