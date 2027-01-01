import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;
import 'package:pulumi_archive/index.dart' as archive;

/// Provisions the Appwrite project behind the taskboard example:
/// a project with email/password auth, a `tasks` table in a TablesDB
/// database, and an `attachments` storage bucket.
///
/// Two provisioning modes, selected by config:
///
/// * **Manual-project mode (default; no organization key):** the project
///   is created ahead of time in the Console (its first API key cannot be
///   minted by API/provider — Appwrite removed key creation) and
///   referenced by ID only; Pulumi does not manage the project itself.
///   Set `appwrite:apiKey` to the project API key and
///   `taskboard:projectId` to the project ID, and a single `pulumi up`
///   creates auth methods, platforms, bucket, database/table/columns,
///   project variables, sites, and deployments. `pulumi destroy` leaves
///   the project intact for re-launch.
/// * **Organization mode** (`appwrite:organizationApiKey` set): two-phase.
///   Phase 1 (`taskboard:includeProjectResources` unset/false) creates
///   only the project with the org key. Then mint a project API key
///   (Console, or `POST /organization/projects/{id}/keys` with the org
///   key — see `record-launch-org.sh`), set `appwrite:apiKey` to it and
///   `taskboard:includeProjectResources=true`, and phase 2 creates
///   everything else.
///
/// Optional stack config: `taskboard:projectId`, `taskboard:region`
/// (organization mode create; default `fra`),
/// `appwrite:endpoint` (default `https://cloud.appwrite.io/v1`).
///
/// This also seeds a demo login (`taskboard:demoEmail` /
/// `taskboard:demoUserId`, secret `taskboard:demoPassword`) and sample
/// tasks owned by it, so a fresh `pulumi up` is immediately usable —
/// no hand-created accounts. The password is write-only (`passwordWo`)
/// and never persisted in state; set it with
/// `pulumi config set --secret taskboard:demoPassword <pw>`.
class AppwriteTaskboardStack extends pulumi.Stack {
  AppwriteTaskboardStack() {
    final config = pulumi.Config('appwrite');
    // Program-only settings live outside the provider namespace:
    // the engine rejects unknown keys in the `appwrite:` namespace
    // when configuring the default provider.
    final taskboard = pulumi.Config('taskboard');
    final projectId = taskboard.get('projectId') ?? 'appwrite-taskboard';
    final region = taskboard.get('region') ?? 'fra';
    // Two provisioning modes (see class doc): organization mode is
    // selected by configuring `appwrite:organizationApiKey`.
    final orgMode = (config.get('organizationApiKey') ?? '').isNotEmpty;
    final includeResources =
        !orgMode || taskboard.get('includeProjectResources') == 'true';
    // Filled in below from the provisioned resources / getSiteDomain.
    pulumi.Output<String>? databaseId;
    pulumi.Output<String>? tableId;
    pulumi.Output<String>? demoEmail;
    pulumi.Output<String>? webUrl;
    pulumi.Output<String>? webPreviewUrl;
    pulumi.Output<String>? mobileWebUrl;
    pulumi.Output<String>? mobilePreviewUrl;
    pulumi.Output<String>? serverUrl;
    pulumi.Output<String>? serverPreviewUrl;

    // In organization mode Pulumi also manages the project itself
    // (created in phase 1 with the org key; resources are gated until
    // phase 2 switches `appwrite:apiKey` to a project key). In manual
    // mode the project is referenced by ID only (see class doc).
    final pulumi.Output<String> projectIdOutput;
    if (orgMode) {
      final project = appwrite.Project(
        'taskboardProject',
        args: appwrite.ProjectArgs(
          projectId: projectId.output(),
          name: 'Appwrite Taskboard'.output(),
          region: region.output(),
        ),
      );
      projectIdOutput = project.projectId;
    } else {
      projectIdOutput = projectId.output();
    }

    if (includeResources) {
      final services = appwrite.ProjectServices(
        'taskboardServices',
        args: appwrite.ProjectServicesArgs(
          projectId: projectIdOutput,
          account: true.output(),
          tablesdb: true.output(),
          storage: true.output(),
          sites: true.output(),
          functions: true.output(),
          users: true.output(),
          teams: true.output(),
        ),
      );

      appwrite.ProjectAuthMethods(
        'taskboardAuthMethods',
        args: appwrite.ProjectAuthMethodsArgs(
          projectId: projectIdOutput,
          emailPassword: true.output(),
        ),
      );

      appwrite.ProjectPlatform(
        'taskboardWeb',
        args: appwrite.ProjectPlatformArgs(
          projectId: projectIdOutput,
          type: 'web'.output(),
          hostname: 'taskboard-web.appwrite.network'.output(),
        ),
      );

      appwrite.ProjectPlatform(
        'taskboardMobileWeb',
        args: appwrite.ProjectPlatformArgs(
          projectId: projectIdOutput,
          type: 'web'.output(),
          hostname: 'taskboard-mobile-web.appwrite.network'.output(),
        ),
      );

      appwrite.StorageBucket(
        'attachments',
        args: appwrite.StorageBucketArgs(
          projectId: projectIdOutput,
          name: 'attachments'.output(),
          permissions: [
            'create("users")',
            'read("users")',
            'update("users")',
            'delete("users")',
          ].output(),
        ),
      );

      final database = appwrite.Tablesdb(
        'taskboard',
        args: appwrite.TablesdbArgs(
          projectId: projectIdOutput,
          name: 'taskboard'.output(),
        ),
      );

      final tasksTable = appwrite.TablesdbTable(
        'tasks',
        args: appwrite.TablesdbTableArgs(
          projectId: projectIdOutput,
          databaseId: database.tablesdbId,
          name: 'tasks'.output(),
          // Row security: rows carry their own per-user permissions for
          // read/update/delete. Creation is still gated at the table level,
          // so any signed-in user may create a row (with owner-only row
          // permissions); guests may not.
          permissions: ['create("users")'].output(),
          rowSecurity: true.output(),
        ),
      );

      final titleColumn = appwrite.TablesdbColumn(
        'title',
        args: appwrite.TablesdbColumnArgs(
          projectId: projectIdOutput,
          databaseId: database.tablesdbId,
          tableId: tasksTable.tablesdbTableId,
          key: 'title'.output(),
          type: 'varchar'.output(),
          size: 255.output(),
          required: true.output(),
        ),
      );

      final completedColumn = appwrite.TablesdbColumn(
        'completed',
        args: appwrite.TablesdbColumnArgs(
          projectId: projectIdOutput,
          databaseId: database.tablesdbId,
          tableId: tasksTable.tablesdbTableId,
          key: 'completed'.output(),
          type: 'boolean'.output(),
          required: false.output(),
          default_: 'false'.output(),
        ),
      );

      final userIdColumn = appwrite.TablesdbColumn(
        'userId',
        args: appwrite.TablesdbColumnArgs(
          projectId: projectIdOutput,
          databaseId: database.tablesdbId,
          tableId: tasksTable.tablesdbTableId,
          key: 'userId'.output(),
          type: 'varchar'.output(),
          size: 255.output(),
          required: true.output(),
        ),
      );

      databaseId = database.tablesdbId;
      tableId = tasksTable.tablesdbTableId;

      appwrite.TablesdbIndex(
        'userIdIndex',
        args: appwrite.TablesdbIndexArgs(
          projectId: projectIdOutput,
          databaseId: database.tablesdbId,
          tableId: tasksTable.tablesdbTableId,
          key: 'user_id_index'.output(),
          type: 'key'.output(),
          columns: ['userId'].output(),
          orders: ['asc'].output(),
        ),
        options: pulumi.CustomResourceOptions(dependsOn: [userIdColumn]),
      );

      // Seeded demo login + sample tasks (see class doc): a fresh
      // `pulumi up` is immediately usable. Skipped unless a demo password
      // is configured.
      final demoPassword = taskboard.get('demoPassword');
      if (demoPassword != null && demoPassword.isNotEmpty) {
        final demoUserId = taskboard.get('demoUserId') ?? 'demo';
        final demoEmailValue = taskboard.get('demoEmail') ?? 'demo@example.com';
        demoEmail = demoEmailValue.output();

        final demoUser = appwrite.AuthUser(
          'demoUser',
          args: appwrite.AuthUserArgs(
            projectId: projectIdOutput,
            authUserId: demoUserId.output(),
            email: demoEmailValue.output(),
            name: 'Demo User'.output(),
            labels: ['demo'].output(),
            passwordWo: demoPassword.output(),
            passwordWoVersion: 1.output(),
          ),
          options: pulumi.CustomResourceOptions(dependsOn: [services]),
        );

        final demoPermissions = [
          'read("user:$demoUserId")',
          'update("user:$demoUserId")',
          'delete("user:$demoUserId")',
        ];
        for (final (rowId, title, completed) in [
          ('demo-task-1', 'Welcome to Taskboard', false),
          ('demo-task-2', 'Mark this task complete', true),
        ]) {
          appwrite.TablesdbRow(
            rowId,
            args: appwrite.TablesdbRowArgs(
              projectId: projectIdOutput,
              databaseId: database.tablesdbId,
              tableId: tasksTable.tablesdbTableId,
              tablesdbRowId: rowId.output(),
              data: jsonEncode({
                'title': title,
                'completed': completed,
                'userId': demoUserId,
              }).output(),
              permissions: demoPermissions.output(),
            ),
            options: pulumi.CustomResourceOptions(
              dependsOn: [demoUser, titleColumn, completedColumn, userIdColumn],
            ),
          );
        }
      }

      // Project variables read by the deployed server from its
      // environment (Appwrite injects project variables into
      // Functions/Sites runtimes).
      appwrite.ProjectVariable(
        'endpointVariable',
        args: appwrite.ProjectVariableArgs(
          projectId: projectIdOutput,
          key: 'APPWRITE_ENDPOINT'.output(),
          value: (config.get('endpoint') ?? 'https://cloud.appwrite.io/v1')
              .output(),
        ),
      );
      appwrite.ProjectVariable(
        'projectIdVariable',
        args: appwrite.ProjectVariableArgs(
          projectId: projectIdOutput,
          key: 'APPWRITE_PROJECT_ID'.output(),
          value: projectIdOutput,
        ),
      );
      // The Routed server addresses the tasks table by ID at runtime.
      appwrite.ProjectVariable(
        'databaseIdVariable',
        args: appwrite.ProjectVariableArgs(
          projectId: projectIdOutput,
          key: 'APPWRITE_DATABASE_ID'.output(),
          value: database.tablesdbId,
        ),
      );
      appwrite.ProjectVariable(
        'tableIdVariable',
        args: appwrite.ProjectVariableArgs(
          projectId: projectIdOutput,
          key: 'APPWRITE_TABLE_ID'.output(),
          value: tasksTable.tablesdbTableId,
        ),
      );

      // Publishing targets: source archives produced by the archive
      // provider (pulumi_archive), built remotely by Appwrite Sites
      // with the commands below.
      const serverUrlConstant = 'https://taskboard-server.appwrite.network';

      const sourceExcludes = [
        '.dart_tool/**',
        '*/.dart_tool/**',
        'build/**',
        '*/build/**',
        'test/**',
        '*/test/**',
      ];

      final serverArchive = archive.File(
        'serverArchive',
        args: archive.FileArgs(
          type: 'tar.gz'.output(),
          sourceDir: pulumi.projectPath('..').output(),
          outputPath: pulumi.projectPath('build/server-source.tar.gz').output(),
          excludes: [
            'infra/**',
            'web/**',
            'mobile/**',
            ...sourceExcludes,
          ].output(),
        ),
      );
      final serverSite = appwrite.Site(
        'taskboardServerSite',
        args: appwrite.SiteArgs(
          projectId: projectIdOutput,
          siteId: 'taskboard-server'.output(),
          name: 'Taskboard Server'.output(),
          // SSR-capable framework so Sites executes the bundled server
          // process instead of serving static files ('other' is static).
          framework: 'jaspr'.output(),
          buildRuntime: 'flutter-3.47'.output(),
          adapter: 'ssr'.output(),
          installCommand: 'dart pub get'.output(),
          buildCommand: 'dart build cli -t server/bin/app.dart -o build'
              .output(),
          outputDirectory: 'build/bundle/bin'.output(),
        ),
        // The server-side stored startCommand (from an earlier site
        // incarnation) otherwise diffs on every preview.
        options: pulumi.CustomResourceOptions(ignoreChanges: ['startCommand']),
      );
      // Secret site variable read by the server at runtime for its
      // server-side TablesDB store (never shipped to clients). Write-only
      // value so the secret is not persisted in Pulumi state.
      appwrite.SiteVariable(
        'serverApiKeyVariable',
        args: appwrite.SiteVariableArgs(
          projectId: projectIdOutput,
          siteId: serverSite.siteId,
          key: 'APPWRITE_API_KEY'.output(),
          secret: true.output(),
          valueWo: (config.get('apiKey') ?? '').output(),
          valueWoVersion: 1.output(),
        ),
      );
      // Stable cookie-protection key for Routed sessions: with the same
      // key across restarts/redeploys, session cookies stay valid.
      // Set with `pulumi config set --secret taskboard:appKey <base64-32B>`.
      appwrite.SiteVariable(
        'serverAppKeyVariable',
        args: appwrite.SiteVariableArgs(
          projectId: projectIdOutput,
          siteId: serverSite.siteId,
          key: 'APP_KEY'.output(),
          secret: true.output(),
          valueWo: (taskboard.get('appKey') ?? '').output(),
          valueWoVersion: 1.output(),
        ),
      );
      final serverDeployment = appwrite.SiteDeployment(
        'taskboardServerDeployment',
        args: appwrite.SiteDeploymentArgs(
          projectId: projectIdOutput,
          siteId: serverSite.siteId,
          sourceType: 'code'.output(),
          codePath: serverArchive.outputPath,
          codeHash: serverArchive.outputSha256,
          activate: true.output(),
          waitForReady: true.output(),
          timeouts: appwrite.SiteDeploymentTimeouts(create: '30m'.output())
              .output(),
        ),
      );

      final mobileArchive = archive.File(
        'mobileArchive',
        args: archive.FileArgs(
          type: 'tar.gz'.output(),
          sourceDir: pulumi.projectPath('..').output(),
          outputPath: pulumi.projectPath('build/mobile-source.tar.gz').output(),
          excludes: ['infra/**', 'web/**', ...sourceExcludes].output(),
        ),
      );
      final mobileSite = appwrite.Site(
        'taskboardMobileSite',
        args: appwrite.SiteArgs(
          projectId: projectIdOutput,
          siteId: 'taskboard-mobile-web'.output(),
          name: 'Taskboard Mobile Web'.output(),
          framework: 'flutter'.output(),
          buildRuntime: 'flutter-3.47'.output(),
          adapter: 'static'.output(),
          installCommand: 'dart pub get'.output(),
          buildCommand:
              'cd mobile && flutter build web --release --dart-define=APPWRITE_PROJECT_ID=$projectId --dart-define=TASKBOARD_SERVER_URL=$serverUrlConstant'
                  .output(),
          outputDirectory: 'mobile/build/web'.output(),
        ),
      );
      final mobileDeployment = appwrite.SiteDeployment(
        'taskboardMobileDeployment',
        args: appwrite.SiteDeploymentArgs(
          projectId: projectIdOutput,
          siteId: mobileSite.siteId,
          sourceType: 'code'.output(),
          codePath: mobileArchive.outputPath,
          codeHash: mobileArchive.outputSha256,
          activate: true.output(),
          waitForReady: true.output(),
          timeouts: appwrite.SiteDeploymentTimeouts(create: '30m'.output())
              .output(),
        ),
      );

      final webArchive = archive.File(
        'webArchive',
        args: archive.FileArgs(
          type: 'tar.gz'.output(),
          sourceDir: pulumi.projectPath('..').output(),
          outputPath: pulumi.projectPath('build/web-source.tar.gz').output(),
          excludes: ['infra/**', 'mobile/**', ...sourceExcludes].output(),
        ),
      );
      final webSite = appwrite.Site(
        'taskboardWebSite',
        args: appwrite.SiteArgs(
          projectId: projectIdOutput,
          siteId: 'taskboard-web'.output(),
          name: 'Taskboard Web'.output(),
          framework: 'jaspr'.output(),
          buildRuntime: 'flutter-3.47'.output(),
          adapter: 'ssr'.output(),
          installCommand: 'dart pub get'.output(),
          buildCommand:
              'cd web && jaspr build --dart-define=APPWRITE_PROJECT_ID=$projectId --dart-define=TASKBOARD_SERVER_URL=$serverUrlConstant'
                  .output(),
          outputDirectory: 'web/build/jaspr'.output(),
        ),
      );
      final webDeployment = appwrite.SiteDeployment(
        'taskboardWebDeployment',
        args: appwrite.SiteDeploymentArgs(
          projectId: projectIdOutput,
          siteId: webSite.siteId,
          sourceType: 'code'.output(),
          codePath: webArchive.outputPath,
          codeHash: webArchive.outputSha256,
          activate: true.output(),
          waitForReady: true.output(),
          timeouts: appwrite.SiteDeploymentTimeouts(create: '30m'.output())
              .output(),
        ),
      );

      // Expose generated site domains as stack outputs via the
      // getSiteDomain data source (needs a key with rules.read scope).
      final webDomain = appwrite.getSiteDomainOutput(
        appwrite.GetSiteDomainArgs(
          siteId: 'taskboard-web'.output(),
          projectId: projectIdOutput,
        ),
        options: pulumi.InvokeOutputOptions(dependsOn: [webDeployment]),
      );
      webUrl = webDomain.apply((r) => 'https://${r.domain}');
      webPreviewUrl = webDomain.apply((r) => 'https://${r.previewDomain}');
      final mobileDomain = appwrite.getSiteDomainOutput(
        appwrite.GetSiteDomainArgs(
          siteId: 'taskboard-mobile-web'.output(),
          projectId: projectIdOutput,
        ),
        options: pulumi.InvokeOutputOptions(dependsOn: [mobileDeployment]),
      );
      mobileWebUrl = mobileDomain.apply((r) => 'https://${r.domain}');
      mobilePreviewUrl = mobileDomain.apply(
        (r) => 'https://${r.previewDomain}',
      );
      final serverDomain = appwrite.getSiteDomainOutput(
        appwrite.GetSiteDomainArgs(
          siteId: 'taskboard-server'.output(),
          projectId: projectIdOutput,
        ),
        options: pulumi.InvokeOutputOptions(dependsOn: [serverDeployment]),
      );
      serverUrl = serverDomain.apply((r) => 'https://${r.domain}');
      serverPreviewUrl = serverDomain.apply(
        (r) => 'https://${r.previewDomain}',
      );
    }

    registerOutputs(<String, Object?>{
      'endpoint': config.get('endpoint') ?? 'https://cloud.appwrite.io/v1',
      'projectId': projectIdOutput,
      // For local runs: export as APPWRITE_DATABASE_ID / APPWRITE_TABLE_ID
      // for the Routed server (deployed, they arrive as project variables).
      'databaseId': ?databaseId,
      'tableId': ?tableId,
      // Seeded demo login (password stays secret in stack config).
      'demoEmail': ?demoEmail,
      'webUrl': ?webUrl,
      'webPreviewUrl': ?webPreviewUrl,
      'mobileWebUrl': ?mobileWebUrl,
      'mobilePreviewUrl': ?mobilePreviewUrl,
      'serverUrl': ?serverUrl,
      'serverPreviewUrl': ?serverPreviewUrl,
    });
  }
}
