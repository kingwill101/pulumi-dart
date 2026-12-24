// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resize_request_status_last_attempt_error_error_error_detail_error_info.dart';
import 'resize_request_status_last_attempt_error_error_error_detail_help.dart';
import 'resize_request_status_last_attempt_error_error_error_detail_localized_message.dart';
import 'resize_request_status_last_attempt_error_error_error_detail_quota_info.dart';

class const ResizeRequestStatusLastAttemptErrorErrorErrorDetail({
  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<ResizeRequestStatusLastAttemptErrorErrorErrorDetailErrorInfo>?
  >?
  errorInfos,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<ResizeRequestStatusLastAttemptErrorErrorErrorDetailHelp>?
  >?
  helps,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<ResizeRequestStatusLastAttemptErrorErrorErrorDetailLocalizedMessage>?
  >?
  localizedMessages,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<ResizeRequestStatusLastAttemptErrorErrorErrorDetailQuotaInfo>?
  >?
  quotaInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResizeRequestStatusLastAttemptErrorErrorErrorDetailErrorInfo>,
            List<Map<String, dynamic>>
          >(
            errorInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeRequestStatusLastAttemptErrorErrorErrorDetailErrorInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'helps':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResizeRequestStatusLastAttemptErrorErrorErrorDetailHelp>,
            List<Map<String, dynamic>>
          >(
            helps,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeRequestStatusLastAttemptErrorErrorErrorDetailHelp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localizedMessages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ResizeRequestStatusLastAttemptErrorErrorErrorDetailLocalizedMessage
            >,
            List<Map<String, dynamic>>
          >(
            localizedMessages,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeRequestStatusLastAttemptErrorErrorErrorDetailLocalizedMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quotaInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResizeRequestStatusLastAttemptErrorErrorErrorDetailQuotaInfo>,
            List<Map<String, dynamic>>
          >(
            quotaInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeRequestStatusLastAttemptErrorErrorErrorDetailQuotaInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorInfos: pulumi.decodeOptionalInput(
        map['errorInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          ResizeRequestStatusLastAttemptErrorErrorErrorDetailErrorInfo.fromMap,
        ),
      ),
      helps: pulumi.decodeOptionalInput(
        map['helps'],
        (value) => pulumi.decodeObjectList(
          value,
          ResizeRequestStatusLastAttemptErrorErrorErrorDetailHelp.fromMap,
        ),
      ),
      localizedMessages: pulumi.decodeOptionalInput(
        map['localizedMessages'],
        (value) => pulumi.decodeObjectList(
          value,
          ResizeRequestStatusLastAttemptErrorErrorErrorDetailLocalizedMessage
              .fromMap,
        ),
      ),
      quotaInfos: pulumi.decodeOptionalInput(
        map['quotaInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          ResizeRequestStatusLastAttemptErrorErrorErrorDetailQuotaInfo.fromMap,
        ),
      ),
    );
  }
}
