// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'view_data_filter_expression.dart';
import 'view_timeouts.dart';

/// {@template pulumi_billing_view_view_args_doc}
/// The set of arguments for View.
/// {@endtemplate}
/// {@macro pulumi_billing_view_view_args_doc}
class const ViewArgs({
  /// Filter Cost Explorer APIs using the expression. See `dataFilterExpression` below for details.
  final pulumi.Input<ViewDataFilterExpression?>? dataFilterExpression,

  /// Description of the custom billing view.
  final pulumi.Input<String?>? description,

  /// Name of the custom billing view to be created.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// List of ARNs of the source data views for the custom billing view.
  final pulumi.Input<List<String>?>? sourceViews,

  /// Key-value map of tags associated with the billing view being created.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ViewTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFilterExpression':
          ?pulumi.Input.mapOptionalInputValue<
            ViewDataFilterExpression,
            Map<String, dynamic>
          >(dataFilterExpression, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'sourceViews': ?sourceViews,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ViewTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFilterExpression: pulumi.decodeOptionalObjectInput(
        map['dataFilterExpression'],
        ViewDataFilterExpression.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceViews: pulumi.decodeOptionalInput(
        map['sourceViews'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ViewTimeouts.fromMap,
      ),
    );
  }
}
