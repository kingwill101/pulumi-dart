// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resize_request_status_error_error_error_detail_error_info.dart';
import 'resize_request_status_error_error_error_detail_help.dart';
import 'resize_request_status_error_error_error_detail_localized_message.dart';
import 'resize_request_status_error_error_error_detail_quota_info.dart';

class const ResizeRequestStatusErrorErrorErrorDetail({
  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<List<ResizeRequestStatusErrorErrorErrorDetailErrorInfo>?>?
  errorInfos,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<List<ResizeRequestStatusErrorErrorErrorDetailHelp>?>?
  helps,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<ResizeRequestStatusErrorErrorErrorDetailLocalizedMessage>?
  >?
  localizedMessages,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<List<ResizeRequestStatusErrorErrorErrorDetailQuotaInfo>?>?
  quotaInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResizeRequestStatusErrorErrorErrorDetailErrorInfo>,
            List<Map<String, dynamic>>
          >(
            errorInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeRequestStatusErrorErrorErrorDetailErrorInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'helps':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResizeRequestStatusErrorErrorErrorDetailHelp>,
            List<Map<String, dynamic>>
          >(
            helps,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeRequestStatusErrorErrorErrorDetailHelp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localizedMessages':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResizeRequestStatusErrorErrorErrorDetailLocalizedMessage>,
            List<Map<String, dynamic>>
          >(
            localizedMessages,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeRequestStatusErrorErrorErrorDetailLocalizedMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quotaInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResizeRequestStatusErrorErrorErrorDetailQuotaInfo>,
            List<Map<String, dynamic>>
          >(
            quotaInfos,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeRequestStatusErrorErrorErrorDetailQuotaInfo,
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
          ResizeRequestStatusErrorErrorErrorDetailErrorInfo.fromMap,
        ),
      ),
      helps: pulumi.decodeOptionalInput(
        map['helps'],
        (value) => pulumi.decodeObjectList(
          value,
          ResizeRequestStatusErrorErrorErrorDetailHelp.fromMap,
        ),
      ),
      localizedMessages: pulumi.decodeOptionalInput(
        map['localizedMessages'],
        (value) => pulumi.decodeObjectList(
          value,
          ResizeRequestStatusErrorErrorErrorDetailLocalizedMessage.fromMap,
        ),
      ),
      quotaInfos: pulumi.decodeOptionalInput(
        map['quotaInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          ResizeRequestStatusErrorErrorErrorDetailQuotaInfo.fromMap,
        ),
      ),
    );
  }
}
