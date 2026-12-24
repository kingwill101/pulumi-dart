// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_info_response.dart';
import 'help_response.dart';
import 'localized_message_response.dart';
import 'quota_exceeded_info_response.dart';

class const InstanceGroupManagerResizeRequestStatusErrorErrorsItemErrorDetailsItemResponse({
  required final pulumi.Input<ErrorInfoResponse> errorInfo,
  required final pulumi.Input<HelpResponse> help,
  required final pulumi.Input<LocalizedMessageResponse> localizedMessage,
  required final pulumi.Input<QuotaExceededInfoResponse> quotaInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorInfo':
          pulumi.Input.mapInputValue<ErrorInfoResponse, Map<String, dynamic>>(
            errorInfo,
            (value) => value.toMap(),
          ),
      'help': pulumi.Input.mapInputValue<HelpResponse, Map<String, dynamic>>(
        help,
        (value) => value.toMap(),
      ),
      'localizedMessage':
          pulumi.Input.mapInputValue<
            LocalizedMessageResponse,
            Map<String, dynamic>
          >(localizedMessage, (value) => value.toMap()),
      'quotaInfo':
          pulumi.Input.mapInputValue<
            QuotaExceededInfoResponse,
            Map<String, dynamic>
          >(quotaInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorInfo: pulumi.decodeObjectInput(
        map['errorInfo'],
        ErrorInfoResponse.fromMap,
      ),
      help: pulumi.decodeObjectInput(map['help'], HelpResponse.fromMap),
      localizedMessage: pulumi.decodeObjectInput(
        map['localizedMessage'],
        LocalizedMessageResponse.fromMap,
      ),
      quotaInfo: pulumi.decodeObjectInput(
        map['quotaInfo'],
        QuotaExceededInfoResponse.fromMap,
      ),
    );
  }
}
