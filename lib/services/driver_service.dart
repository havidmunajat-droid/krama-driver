import 'package:supabase_flutter/supabase_flutter.dart';

class DriverService {
  final supabase = Supabase.instance.client;

  // Go Online
  Future<void> goOnline({required double lat, required double lng}) async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    // Update atau insert ke tabel drivers
    final existing = await supabase
        .from('drivers')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    if (existing == null) {
      await supabase.from('drivers').insert({
        'id': user.id,
        'phone': user.phone ?? '',
        'full_name': user.userMetadata?['full_name'] ?? '',
        'is_online': true,
        'current_lat': lat,
        'current_lng': lng,
        'vehicle_type': 'motor',
      });
    } else {
      await supabase
          .from('drivers')
          .update({'is_online': true, 'current_lat': lat, 'current_lng': lng})
          .eq('id', user.id);
    }
  }

  // Go Offline
  Future<void> goOffline() async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    await supabase
        .from('drivers')
        .update({'is_online': false})
        .eq('id', user.id);
  }

  // Cek status online
  Future<bool> isOnline() async {
    final user = supabase.auth.currentUser;
    if (user == null) return false;

    final data = await supabase
        .from('drivers')
        .select('is_online')
        .eq('id', user.id)
        .maybeSingle();
    return data?['is_online'] ?? false;
  }
}
