// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_siteverification_owner_owner_args_doc}
/// The set of arguments for Owner.
/// {@endtemplate}
/// {@macro pulumi_siteverification_owner_owner_args_doc}
class const OwnerArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  ///
  /// - - -
  final pulumi.Input<String?>? deletionPolicy,

  /// The email of the user to be added as an owner.
  required final pulumi.Input<String> email,

  /// The id of of the web resource to which the owner will be added, in the form `webResource/&lt;resource_id&gt;`,
  /// such as `webResource/https://www.example.com/`
  required final pulumi.Input<String> webResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'email': email,
      'webResourceId': webResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      webResourceId: pulumi.decodeInput(
        map['webResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
