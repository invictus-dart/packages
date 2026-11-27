import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';
import 'metering_point_factory_impl.dart';

final class SurfaceOrientedMeteringPointFactoryImpl
    extends MeteringPointFactoryImpl
    implements SurfaceOrientedMeteringPointFactory {
  @override
  final SurfaceOrientedMeteringPointFactoryProxyApi api;

  SurfaceOrientedMeteringPointFactoryImpl.internal(this.api);
}

final class SurfaceOrientedMeteringPointFactoryChannelImpl
    extends SurfaceOrientedMeteringPointFactoryChannel {
  @override
  SurfaceOrientedMeteringPointFactory create(double width, double height) {
    final api = SurfaceOrientedMeteringPointFactoryProxyApi(
      width: width,
      height: height,
    );
    return SurfaceOrientedMeteringPointFactoryImpl.internal(api);
  }
}
