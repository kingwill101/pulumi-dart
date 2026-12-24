// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_resize_request_status_error_error_error_detail_error_info.dart';
import 'region_resize_request_status_error_error_error_detail_help.dart';
import 'region_resize_request_status_error_error_error_detail_localized_message.dart';
import 'region_resize_request_status_error_error_error_detail_quota_info.dart';

class const RegionResizeRequestStatusErrorErrorErrorDetail({
  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionResizeRequestStatusErrorErrorErrorDetailErrorInfo>?
  >?
  errorInfos,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<List<RegionResizeRequestStatusErrorErrorErrorDetailHelp>?>?
  helps,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionResizeRequestStatusErrorErrorErrorDetailLocalizedMessage>?
  >?
  localizedMessages,

  /// (Output)
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<RegionResizeRequestStatusErrorErrorErrorDetailQuotaInfo>?
  >?
  quotaInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionResizeRequestStatusErrorErrorErrorDetailErrorInfo>,
            List<Map<String, dynamic>>
          >(
            errorInfos,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatusErrorErrorErrorDetailErrorInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'helps':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionResizeRequestStatusErrorErrorErrorDetailHelp>,
            List<Map<String, dynamic>>
          >(
            helps,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatusErrorErrorErrorDetailHelp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localizedMessages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionResizeRequestStatusErrorErrorErrorDetailLocalizedMessage
            >,
            List<Map<String, dynamic>>
          >(
            localizedMessages,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatusErrorErrorErrorDetailLocalizedMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'quotaInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionResizeRequestStatusErrorErrorErrorDetailQuotaInfo>,
            List<Map<String, dynamic>>
          >(
            quotaInfos,
            (value) =>
                pulumi.Input.encodeList<
                  RegionResizeRequestStatusErrorErrorErrorDetailQuotaInfo,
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
          RegionResizeRequestStatusErrorErrorErrorDetailErrorInfo.fromMap,
        ),
      ),
      helps: pulumi.decodeOptionalInput(
        map['helps'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionResizeRequestStatusErrorErrorErrorDetailHelp.fromMap,
        ),
      ),
      localizedMessages: pulumi.decodeOptionalInput(
        map['localizedMessages'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionResizeRequestStatusErrorErrorErrorDetailLocalizedMessage
              .fromMap,
        ),
      ),
      quotaInfos: pulumi.decodeOptionalInput(
        map['quotaInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionResizeRequestStatusErrorErrorErrorDetailQuotaInfo.fromMap,
        ),
      ),
    );
  }
}
