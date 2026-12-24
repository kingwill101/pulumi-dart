// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'view_data_filter_expression.dart';
import 'view_timeouts.dart';

/// Input properties used for looking up and filtering View resources.
class const ViewState({
  /// ARN of the View.
  final pulumi.Input<String?>? arn,

  /// Type of billing group. Valid values are PRIMARY|BILLING_GROUP|CUSTOM.
  final pulumi.Input<String?>? billingViewType,

  /// Timestamp when the billing view was created.
  final pulumi.Input<String?>? createdAt,

  /// Filter Cost Explorer APIs using the expression. See `dataFilterExpression` below for details.
  final pulumi.Input<ViewDataFilterExpression?>? dataFilterExpression,

  /// Number of billing views that use this billing view as a source.
  final pulumi.Input<int?>? derivedViewCount,

  /// Description of the custom billing view.
  final pulumi.Input<String?>? description,

  /// Name of the custom billing view to be created.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Account owner of the billing view.
  final pulumi.Input<String?>? ownerAccountId,

  /// AWS account ID that owns the source billing view, if this is a derived billing view.
  final pulumi.Input<String?>? sourceAccountId,

  /// Number of source views associated with this billing view.
  final pulumi.Input<int?>? sourceViewCount,

  /// List of ARNs of the source data views for the custom billing view.
  final pulumi.Input<List<String>?>? sourceViews,

  /// Key-value map of tags associated with the billing view being created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// List of key value map specifying tags associated to the billing view.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ViewTimeouts?>? timeouts,

  /// Time when the billing view was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// Timestamp of when the billing view definition was last updated.
  final pulumi.Input<String?>? viewDefinitionLastUpdatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'billingViewType': ?billingViewType,
      'createdAt': ?createdAt,
      'dataFilterExpression':
          ?pulumi.Input.mapOptionalInputValue<
            ViewDataFilterExpression,
            Map<String, dynamic>
          >(dataFilterExpression, (value) => value.toMap()),
      'derivedViewCount': ?derivedViewCount,
      'description': ?description,
      'name': ?name,
      'ownerAccountId': ?ownerAccountId,
      'sourceAccountId': ?sourceAccountId,
      'sourceViewCount': ?sourceViewCount,
      'sourceViews': ?sourceViews,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ViewTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'updatedAt': ?updatedAt,
      'viewDefinitionLastUpdatedAt': ?viewDefinitionLastUpdatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      billingViewType: pulumi.decodeOptionalInput(
        map['billingViewType'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dataFilterExpression: pulumi.decodeOptionalObjectInput(
        map['dataFilterExpression'],
        ViewDataFilterExpression.fromMap,
      ),
      derivedViewCount: pulumi.decodeOptionalInput(
        map['derivedViewCount'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      sourceAccountId: pulumi.decodeOptionalInput(
        map['sourceAccountId'],
        pulumi.decodeString,
      ),
      sourceViewCount: pulumi.decodeOptionalInput(
        map['sourceViewCount'],
        pulumi.decodeInt,
      ),
      sourceViews: pulumi.decodeOptionalInput(
        map['sourceViews'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ViewTimeouts.fromMap,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      viewDefinitionLastUpdatedAt: pulumi.decodeOptionalInput(
        map['viewDefinitionLastUpdatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
