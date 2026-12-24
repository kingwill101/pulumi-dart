// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain_cert_preference.dart';

/// {@template pulumi_firebasehosting_v1beta1_custom_domain_args_doc}
/// The set of arguments for CustomDomain.
/// {@endtemplate}
/// {@macro pulumi_firebasehosting_v1beta1_custom_domain_args_doc}
class const CustomDomainArgs({
  /// Annotations you can add to leave both human- and machine-readable metadata about your `CustomDomain`.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// A field that lets you specify which SSL certificate type Hosting creates for your domain name. Spark plan custom domains only have access to the `GROUPED` cert type, while Blaze plan domains can select any option.
  final pulumi.Input<CustomDomainCertPreference?>? certPreference,

  /// Required. The ID of the `CustomDomain`, which is the domain name you'd like to use with Firebase Hosting.
  required final pulumi.Input<String> customDomainId,

  /// Labels used for extra metadata and/or filtering.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? project,

  /// A domain name that this `CustomDomain` should direct traffic towards. If specified, Hosting will respond to requests against this custom domain with an HTTP 301 code, and route traffic to the specified `redirect_target` instead.
  final pulumi.Input<String?>? redirectTarget,
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'certPreference':
          ?pulumi.Input.mapOptionalInputValue<
            CustomDomainCertPreference,
            String
          >(certPreference, (value) => value.wireValue),
      'customDomainId': customDomainId,
      'labels': ?labels,
      'project': ?project,
      'redirectTarget': ?redirectTarget,
      'siteId': siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      certPreference: pulumi.decodeEnumOptionalInput(
        map['certPreference'],
        CustomDomainCertPreference.fromValue,
      ),
      customDomainId: pulumi.decodeInput(
        map['customDomainId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      redirectTarget: pulumi.decodeOptionalInput(
        map['redirectTarget'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
