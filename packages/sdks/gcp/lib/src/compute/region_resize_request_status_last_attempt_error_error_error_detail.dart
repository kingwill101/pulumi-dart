// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_resize_request_status_last_attempt_error_error_error_detail_error_info.dart';
import 'region_resize_request_status_last_attempt_error_error_error_detail_help.dart';
import 'region_resize_request_status_last_attempt_error_error_error_detail_localized_message.dart';
import 'region_resize_request_status_last_attempt_error_error_error_detail_quota_info.dart';

class const RegionResizeRequestStatusLastAttemptErrorErrorErrorDetail({
  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailErrorInfo>?
  >?
  errorInfos,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailHelp>?
  >?
  helps,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailLocalizedMessage
    >?
  >?
  localizedMessages,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailQuotaInfo>?
  >?
  quotaInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailErrorInfo
            >,
            List<Map<String, dynamic>>
          >(
            errorInfos,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailErrorInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'helps':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailHelp>,
            List<Map<String, dynamic>>
          >(
            helps,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailHelp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localizedMessages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailLocalizedMessage
            >,
            List<Map<String, dynamic>>
          >(
            localizedMessages,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailLocalizedMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quotaInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailQuotaInfo
            >,
            List<Map<String, dynamic>>
          >(
            quotaInfos,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailQuotaInfo,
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
          RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailErrorInfo
              .fromMap,
        ),
      ),
      helps: pulumi.decodeOptionalInput(
        map['helps'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailHelp.fromMap,
        ),
      ),
      localizedMessages: pulumi.decodeOptionalInput(
        map['localizedMessages'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailLocalizedMessage
              .fromMap,
        ),
      ),
      quotaInfos: pulumi.decodeOptionalInput(
        map['quotaInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionResizeRequestStatusLastAttemptErrorErrorErrorDetailQuotaInfo
              .fromMap,
        ),
      ),
    );
  }
}
