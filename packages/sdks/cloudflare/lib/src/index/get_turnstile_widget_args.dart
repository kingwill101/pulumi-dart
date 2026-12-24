// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_turnstile_widget_filter.dart';

/// {@template pulumi_index_get_turnstile_widget_get_turnstile_widget_args_doc}
/// Arguments for getTurnstileWidget.
/// {@endtemplate}
/// {@macro pulumi_index_get_turnstile_widget_get_turnstile_widget_args_doc}
class const GetTurnstileWidgetArgs({
  /// Identifier
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetTurnstileWidgetFilter?>? filter,

  /// Unique identifier for a Turnstile widget.
  final pulumi.Input<String?>? sitekey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetTurnstileWidgetFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'sitekey': ?sitekey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetTurnstileWidgetFilter.fromMap,
      ),
      sitekey: pulumi.decodeOptionalInput(map['sitekey'], pulumi.decodeString),
    );
  }
}
