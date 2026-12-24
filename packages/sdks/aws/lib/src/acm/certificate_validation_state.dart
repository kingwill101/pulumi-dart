// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CertificateValidation resources.
class const CertificateValidationState({
  /// ARN of the certificate that is being validated.
  final pulumi.Input<String?>? certificateArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of FQDNs that implement the validation. Only valid for DNS validation method ACM certificates. If this is set, the resource can implement additional sanity checks and has an explicit dependency on the resource that is implementing the validation
  final pulumi.Input<List<String>?>? validationRecordFqdns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': ?certificateArn,
      'region': ?region,
      'validationRecordFqdns': ?validationRecordFqdns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      validationRecordFqdns: pulumi.decodeOptionalInput(
        map['validationRecordFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
