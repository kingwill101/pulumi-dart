import 'package:pulumi/pulumi.dart' as pulumi;

enum ContactNotificationCategorySubscriptionsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  notificationCategoryUnspecified("NOTIFICATION_CATEGORY_UNSPECIFIED"),
  all("ALL"),
  suspension("SUSPENSION"),
  security("SECURITY"),
  technical("TECHNICAL"),
  billing("BILLING"),
  legal("LEGAL"),
  productUpdates("PRODUCT_UPDATES"),
  technicalIncidents("TECHNICAL_INCIDENTS");

  static ContactNotificationCategorySubscriptionsItem fromValue(String value) =>
      switch (value) {
        "NOTIFICATION_CATEGORY_UNSPECIFIED" => .notificationCategoryUnspecified,
        "ALL" => .all,
        "SUSPENSION" => .suspension,
        "SECURITY" => .security,
        "TECHNICAL" => .technical,
        "BILLING" => .billing,
        "LEGAL" => .legal,
        "PRODUCT_UPDATES" => .productUpdates,
        "TECHNICAL_INCIDENTS" => .technicalIncidents,
        _ => throw ArgumentError(
          'Unknown ContactNotificationCategorySubscriptionsItem value: $value',
        ),
      };
}
