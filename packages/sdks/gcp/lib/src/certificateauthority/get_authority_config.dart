// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_authority_config_subject_config.dart';
import 'get_authority_config_subject_key_id.dart';
import 'get_authority_config_x509_config.dart';

class const GetAuthorityConfig({
  /// Specifies some of the values in a certificate that are related to the subject.
  required final pulumi.Input<List<GetAuthorityConfigSubjectConfig>>
  subjectConfigs,

  /// When specified this provides a custom SKI to be used in the certificate. This should only be used to maintain a SKI of an existing CA originally created outside CA service, which was not generated using method (1) described in RFC 5280 section 4.2.1.2..
  required final pulumi.Input<List<GetAuthorityConfigSubjectKeyId>>
  subjectKeyIds,

  /// Describes how some of the technical X.509 fields in a certificate should be populated.
  required final pulumi.Input<List<GetAuthorityConfigX509Config>> x509Configs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectConfigs':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigSubjectConfig>,
            List<Map<String, dynamic>>
          >(
            subjectConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigSubjectConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subjectKeyIds':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigSubjectKeyId>,
            List<Map<String, dynamic>>
          >(
            subjectKeyIds,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigSubjectKeyId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'x509Configs':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigX509Config>,
            List<Map<String, dynamic>>
          >(
            x509Configs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigX509Config,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectConfigs: pulumi.decodeInput(
        map['subjectConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigSubjectConfig.fromMap,
        ),
      ),
      subjectKeyIds: pulumi.decodeInput(
        map['subjectKeyIds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigSubjectKeyId.fromMap,
        ),
      ),
      x509Configs: pulumi.decodeInput(
        map['x509Configs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigX509Config.fromMap,
        ),
      ),
    );
  }
}
