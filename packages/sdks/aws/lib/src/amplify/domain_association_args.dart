// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_association_certificate_settings.dart';
import 'domain_association_sub_domain.dart';

/// {@template pulumi_amplify_domain_association_domain_association_args_doc}
/// The set of arguments for DomainAssociation.
/// {@endtemplate}
/// {@macro pulumi_amplify_domain_association_domain_association_args_doc}
class const DomainAssociationArgs({
  /// Unique ID for an Amplify app.
  required final pulumi.Input<String> appId,

  /// The type of SSL/TLS certificate to use for your custom domain. If you don't specify a certificate type, Amplify uses the default certificate that it provisions and manages for you.
  final pulumi.Input<DomainAssociationCertificateSettings?>?
  certificateSettings,

  /// Domain name for the domain association.
  required final pulumi.Input<String> domainName,

  /// Enables the automated creation of subdomains for branches.
  final pulumi.Input<bool?>? enableAutoSubDomain,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Setting for the subdomain. Documented below.
  required final pulumi.Input<List<DomainAssociationSubDomain>> subDomains,

  /// If enabled, the resource will wait for the domain association status to change to `PENDING_DEPLOYMENT` or `AVAILABLE`. Setting this to `false` will skip the process. Default: `true`.
  final pulumi.Input<bool?>? waitForVerification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'certificateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainAssociationCertificateSettings,
            Map<String, dynamic>
          >(certificateSettings, (value) => value.toMap()),
      'domainName': domainName,
      'enableAutoSubDomain': ?enableAutoSubDomain,
      'region': ?region,
      'subDomains':
          pulumi.Input.mapInputValue<
            List<DomainAssociationSubDomain>,
            List<Map<String, dynamic>>
          >(
            subDomains,
            (value) =>
                pulumi.Input.encodeList<
                  DomainAssociationSubDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'waitForVerification': ?waitForVerification,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      certificateSettings: pulumi.decodeOptionalObjectInput(
        map['certificateSettings'],
        DomainAssociationCertificateSettings.fromMap,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      enableAutoSubDomain: pulumi.decodeOptionalInput(
        map['enableAutoSubDomain'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subDomains: pulumi.decodeInput(
        map['subDomains'],
        (value) =>
            pulumi.decodeObjectList(value, DomainAssociationSubDomain.fromMap),
      ),
      waitForVerification: pulumi.decodeOptionalInput(
        map['waitForVerification'],
        pulumi.decodeBool,
      ),
    );
  }
}
