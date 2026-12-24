// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_essentialcontacts_contact_contact_args_doc}
/// The set of arguments for Contact.
/// {@endtemplate}
/// {@macro pulumi_essentialcontacts_contact_contact_args_doc}
class const ContactArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The email address to send notifications to. This does not need to be a Google account.
  required final pulumi.Input<String> email,

  /// The preferred language for notifications, as a ISO 639-1 language code. See Supported languages for a list of supported languages.
  required final pulumi.Input<String> languageTag,

  /// The categories of notifications that the contact will receive communications for.
  required final pulumi.Input<List<String>> notificationCategorySubscriptions,

  /// The resource to save this contact for. Format: organizations/{organization_id}, folders/{folder_id} or projects/{project_id}
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'email': email,
      'languageTag': languageTag,
      'notificationCategorySubscriptions': notificationCategorySubscriptions,
      'parent': parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      languageTag: pulumi.decodeInput(map['languageTag'], pulumi.decodeString),
      notificationCategorySubscriptions: pulumi.decodeInput(
        map['notificationCategorySubscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
    );
  }
}
