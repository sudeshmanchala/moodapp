import 'package:cloud_firestore/cloud_firestore.dart';
import 'mood_entry.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'moods';

  Future<void> addMoodEntry(MoodEntry entry) {
    return _firestore.collection(_collectionName).add({
      'mood': entry.mood,
      'journal': entry.journal,
      'timestamp': entry.timestamp,
      'stressLevel': entry.stressLevel,
    });
  }

  Stream<List<MoodEntry>> getMoodHistory() {
    return _firestore.collection(_collectionName).orderBy('timestamp', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return MoodEntry(
          mood: doc['mood'],
          journal: doc['journal'],
          timestamp: (doc['timestamp'] as Timestamp).toDate(),
          stressLevel: doc['stressLevel'],
        );
      }).toList();
    });
  }
}
