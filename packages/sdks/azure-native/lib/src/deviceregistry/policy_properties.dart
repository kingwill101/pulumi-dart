// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_configuration.dart';

/// Details of the Credential Policy.
class const PolicyProperties({
  /// The certificate configuration.
  final pulumi.Input<CertificateConfiguration?>? certificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateConfiguration,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        CertificateConfiguration.fromMap,
      ),
    );
  }
}
