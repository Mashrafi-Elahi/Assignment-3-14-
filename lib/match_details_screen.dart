

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class MatchDetailsScreen extends StatelessWidget {
  final DocumentReference matchRef;

  const MatchDetailsScreen({Key? key, required this.matchRef}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
        stream: matchRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              appBar: AppBar(),
              body: const Center(child: CircularProgressIndicator()),
            );
          }
          if (!snapshot.hasData || snapshot.data!.data() == null) {
            return Scaffold(
              appBar: AppBar(),
              body: const Center(child: Text('No data available.')),
            );
          }
          if (snapshot.hasError) {
            return Scaffold(
              appBar: AppBar(),
              body: const Center(child: Text('Something went wrong!')),
            );
          }

          final matchData = snapshot.data!.data() as Map<String, dynamic>;
          final scoreTeamA = matchData['score_team_a']?.toString() ?? '0';
          final scoreTeamB = matchData['score_team_b']?.toString() ?? '0';

          return Scaffold(
            appBar: AppBar(
              title: Text(matchData['match_name'] ?? 'Match Details'),
              elevation: 0,
            ),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          matchData['match_name'] ?? 'N/A',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _buildScoreDisplay('Team A', scoreTeamA),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Text(
                                ':',
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            _buildScoreDisplay('Team B', scoreTeamB),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _buildInfoRow('Running Time', matchData['running_time'] ?? '00:00'),
                        const SizedBox(height: 12),
                        _buildInfoRow('Total Time', matchData['total_time'] ?? '90:00'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        });
  }

  Widget _buildScoreDisplay(String teamName, String score) {
    return Column(
      children: [
        Text(
          teamName,
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
        const SizedBox(height: 8),
        Text(
          score,
          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, color: Colors.black54),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

