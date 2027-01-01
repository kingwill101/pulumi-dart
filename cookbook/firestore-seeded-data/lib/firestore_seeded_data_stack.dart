import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_cookbook_components/pulumi_dart_cookbook_components.dart';

/// Provisions the seeded document-store recipe on either Firestore or
/// DynamoDB. The data contract is shared; the storage implementation remains
/// native to the selected provider.
class FirestoreSeededDataStack extends pulumi.Stack {
  FirestoreSeededDataStack() {
    final config = pulumi.Config();
    final provider = cookbookProvider(config);
    final documents = _documents();

    late final DocumentStore database;
    if (provider == CookbookProvider.aws) {
      final region = config.get('region') ?? 'us-east-1';
      database = AwsDocumentStore(
        'default-database',
        tableName: (config.get('tableName') ?? 'cookbook-documents').output(),
        region: region.output(),
      );
    } else {
      final gcpConfig = pulumi.Config('gcp');
      final projectId = gcpConfig.require('project');
      final region = gcpConfig.get('region') ?? 'asia-northeast1';
      final gcpDatabase = GcpDocumentStore(
        'default-database',
        project: projectId.output(),
        location: region.output(),
      );
      gcpDatabase.addCompositeIndex(
        collection: 'pricing_tiers',
        firstField: 'monthly_usd',
        secondField: 'label',
      );
      gcpDatabase.addDailyBackup(retention: '604800s');
      database = gcpDatabase;
    }

    for (final document in documents) {
      database.put(document);
    }

    registerOutputs({
      'provider': provider.name.output(),
      'database_name': database.name,
      'document_count': documents.length.output(),
    });
  }

  List<SeedDocument> _documents() => const [
    SeedDocument(
      collection: 'feature_flags',
      id: 'dark_mode',
      fields: {
        'enabled': true,
        'rollout_pct': 100,
        'last_updated': '2026-05-22T00:00:00.000Z',
      },
    ),
    SeedDocument(
      collection: 'feature_flags',
      id: 'new_checkout',
      fields: {
        'enabled': false,
        'rollout_pct': 0,
        'target_regions': ['us', 'jp'],
      },
    ),
    SeedDocument(
      collection: 'feature_flags',
      id: 'beta_invites',
      fields: {
        'enabled': true,
        'rollout_pct': 5,
        'target_users': ['founder@example.com'],
        'metadata': {'requested_by': 'product-team'},
      },
    ),
    SeedDocument(
      collection: 'pricing_tiers',
      id: 'free',
      fields: {
        'label': 'Free',
        'monthly_usd': 0,
        'features': ['analytics_basic'],
      },
    ),
    SeedDocument(
      collection: 'pricing_tiers',
      id: 'pro',
      fields: {
        'label': 'Pro',
        'monthly_usd': 29,
        'features': ['analytics_basic', 'priority_support'],
      },
    ),
    SeedDocument(
      collection: 'pricing_tiers',
      id: 'enterprise',
      fields: {
        'label': 'Enterprise',
        'monthly_usd': 499,
        'features': ['analytics_basic', 'priority_support', 'sso', 'audit_log'],
        'preferred_billing': 'billing_profiles/annual',
      },
    ),
    SeedDocument(
      collection: 'i18n',
      id: 'en',
      fields: {
        'greeting': 'Hello',
        'currency_symbol': r'$',
        'date_format': 'MM/DD/YYYY',
        'translations': {'subscribe': 'Subscribe', 'cancel': 'Cancel'},
      },
    ),
    SeedDocument(
      collection: 'i18n',
      id: 'ja',
      fields: {
        'greeting': 'こんにちは',
        'currency_symbol': '¥',
        'date_format': 'YYYY/MM/DD',
        'translations': {'subscribe': '登録', 'cancel': 'キャンセル'},
      },
    ),
    SeedDocument(
      collection: 'i18n',
      id: 'ko',
      fields: {
        'greeting': '안녕하세요',
        'currency_symbol': '₩',
        'date_format': 'YYYY-MM-DD',
        'translations': {'subscribe': '구독', 'cancel': '취소'},
      },
    ),
    SeedDocument(
      collection: 'regions',
      id: 'us',
      fields: {
        'name': 'United States',
        'currency': 'USD',
        'office_location': {'latitude': 37.7749, 'longitude': -122.4194},
        'shipping_zones': ['west', 'central', 'east'],
      },
    ),
    SeedDocument(
      collection: 'regions',
      id: 'jp',
      fields: {
        'name': 'Japan',
        'currency': 'JPY',
        'office_location': {'latitude': 35.6762, 'longitude': 139.6503},
        'vat_rate': 0.10,
      },
    ),
  ];
}
