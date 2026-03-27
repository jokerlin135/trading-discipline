export 'package:trading_discipline/app/service_providers.dart';
export 'package:trading_discipline/features/reset/reset_controller.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/features/reset/reset_controller.dart';

final resetControllerProvider =
    NotifierProvider.autoDispose<FomoResetController, FomoResetUiState>(
      FomoResetController.new,
    );
