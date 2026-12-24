// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_contact_contact_args_doc}
/// The set of arguments for Contact.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_contact_contact_args_doc}
class const ContactArgs({
  /// Whether to send security alerts notifications to the security contact.
  required final pulumi.Input<bool> alertNotifications,

  /// Whether to send security alerts notifications to subscription admins.
  required final pulumi.Input<bool> alertsToAdmins,

  /// The email of the Security Center Contact.
  required final pulumi.Input<String> email,

  /// The name of the Security Center Contact. Changing this forces a new Security Center Contact to be created.
  final pulumi.Input<String?>? name,

  /// The phone number of the Security Center Contact.
  final pulumi.Input<String?>? phone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertNotifications': alertNotifications,
      'alertsToAdmins': alertsToAdmins,
      'email': email,
      'name': ?name,
      'phone': ?phone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertNotifications: pulumi.decodeInput(
        map['alertNotifications'],
        pulumi.decodeBool,
      ),
      alertsToAdmins: pulumi.decodeInput(
        map['alertsToAdmins'],
        pulumi.decodeBool,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
    );
  }
}
