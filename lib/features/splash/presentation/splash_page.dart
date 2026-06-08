import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/config/app_config.dart';
import '../../crypto/presentation/list/crypto_list_page.dart';
import '../../crypto/presentation/list/crypto_list_view_model.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  static const routeName = '/';

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    unawaited(_openHomeWhenReady());
  }

  Future<void> _openHomeWhenReady() async {
    final viewModel = context.read<CryptoListViewModel>();
    final bootstrap = viewModel.bootstrap();
    final minimumVisibility = Future<void>.delayed(
      AppConfig.splashMinimumVisibility,
    );

    await Future.any([
      Future.wait([bootstrap, minimumVisibility]),
      Future<void>.delayed(AppConfig.splashMaxWait),
    ]);

    if (!mounted) {
      return;
    }

    Navigator.of(context).pushReplacementNamed(CryptoListPage.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: SplashContent()));
  }
}

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SplashLogo(),
            const SizedBox(height: 24),
            Text(
              'Crypto Pulse',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: const Color(0xFF172026),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Актуальні курси криптовалют',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: Colors.blueGrey.shade700),
            ),
            const SizedBox(height: 32),
            const SizedBox(
              width: 44,
              height: 44,
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
          ],
        ),
      ),
    );
  }
}

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFF006D77),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22006D77),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: const SizedBox.square(
        dimension: 88,
        child: Icon(
          Icons.currency_bitcoin_rounded,
          color: Colors.white,
          size: 48,
        ),
      ),
    );
  }
}
