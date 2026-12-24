// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_info_response_compute_beta.dart';
import 'help_response_compute_beta.dart';
import 'localized_message_response_compute_beta.dart';
import 'quota_exceeded_info_response_compute_beta.dart';

class const InstanceGroupManagerResizeRequestStatusErrorErrorsItemErrorDetailsItemResponseComputeBeta({
  required final pulumi.Input<ErrorInfoResponseComputeBeta> errorInfo,
  required final pulumi.Input<HelpResponseComputeBeta> help,
  required final pulumi.Input<LocalizedMessageResponseComputeBeta>
  localizedMessage,
  required final pulumi.Input<QuotaExceededInfoResponseComputeBeta> quotaInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorInfo':
          pulumi.Input.mapInputValue<
            ErrorInfoResponseComputeBeta,
            Map<String, dynamic>
          >(errorInfo, (value) => value.toMap()),
      'help':
          pulumi.Input.mapInputValue<
            HelpResponseComputeBeta,
            Map<String, dynamic>
          >(help, (value) => value.toMap()),
      'localizedMessage':
          pulumi.Input.mapInputValue<
            LocalizedMessageResponseComputeBeta,
            Map<String, dynamic>
          >(localizedMessage, (value) => value.toMap()),
      'quotaInfo':
          pulumi.Input.mapInputValue<
            QuotaExceededInfoResponseComputeBeta,
            Map<String, dynamic>
          >(quotaInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorInfo: pulumi.decodeObjectInput(
        map['errorInfo'],
        ErrorInfoResponseComputeBeta.fromMap,
      ),
      help: pulumi.decodeObjectInput(
        map['help'],
        HelpResponseComputeBeta.fromMap,
      ),
      localizedMessage: pulumi.decodeObjectInput(
        map['localizedMessage'],
        LocalizedMessageResponseComputeBeta.fromMap,
      ),
      quotaInfo: pulumi.decodeObjectInput(
        map['quotaInfo'],
        QuotaExceededInfoResponseComputeBeta.fromMap,
      ),
    );
  }
}
