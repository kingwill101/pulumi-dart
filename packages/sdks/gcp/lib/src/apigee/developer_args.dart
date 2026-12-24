// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'developer_attribute.dart';

/// {@template pulumi_apigee_developer_developer_args_doc}
/// The set of arguments for Developer.
/// {@endtemplate}
/// {@macro pulumi_apigee_developer_developer_args_doc}
class const DeveloperArgs({
  /// Developer attributes (name/value pairs). The custom attribute limit is 18.
  /// Structure is documented below.
  final pulumi.Input<List<DeveloperAttribute>?>? attributes,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Email address of the developer. This value is used to uniquely identify the developer in Apigee hybrid. Note that the email address has to be in lowercase only..
  required final pulumi.Input<String> email,

  /// First name of the developer.
  required final pulumi.Input<String> firstName,

  /// Last name of the developer.
  required final pulumi.Input<String> lastName,

  /// The Apigee Organization associated with the Apigee instance,
  /// in the format `organizations/{{org_name}}`.
  required final pulumi.Input<String> orgId,

  /// User name of the developer. Not used by Apigee hybrid.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeveloperAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  DeveloperAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'orgId': orgId,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(value, DeveloperAttribute.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
