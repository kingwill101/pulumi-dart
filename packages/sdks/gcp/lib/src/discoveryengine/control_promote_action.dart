// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_promote_action_search_link_promotion.dart';

class const ControlPromoteAction({
  /// The data store to promote.
  required final pulumi.Input<String> dataStore,

  /// The search link promotion to apply to the search results.
  /// Structure is documented below.
  required final pulumi.Input<ControlPromoteActionSearchLinkPromotion>
  searchLinkPromotion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStore': dataStore,
      'searchLinkPromotion':
          pulumi.Input.mapInputValue<
            ControlPromoteActionSearchLinkPromotion,
            Map<String, dynamic>
          >(searchLinkPromotion, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStore: pulumi.decodeInput(map['dataStore'], pulumi.decodeString),
      searchLinkPromotion: pulumi.decodeObjectInput(
        map['searchLinkPromotion'],
        ControlPromoteActionSearchLinkPromotion.fromMap,
      ),
    );
  }
}
