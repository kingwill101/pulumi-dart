import 'package:pulumi/pulumi.dart' as pulumi;

/// The action.
enum SubscriptionNotificationOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notDefined("NotDefined"),
  deleteAllResources("DeleteAllResources"),
  softDeleteAllResources("SoftDeleteAllResources"),
  noOp("NoOp"),
  billingCancellation("BillingCancellation"),
  undoSoftDelete("UndoSoftDelete");

  static SubscriptionNotificationOperation fromValue(String value) =>
      switch (value) {
        "NotDefined" => .notDefined,
        "DeleteAllResources" => .deleteAllResources,
        "SoftDeleteAllResources" => .softDeleteAllResources,
        "NoOp" => .noOp,
        "BillingCancellation" => .billingCancellation,
        "UndoSoftDelete" => .undoSoftDelete,
        _ => throw ArgumentError(
          'Unknown SubscriptionNotificationOperation value: $value',
        ),
      };
}
