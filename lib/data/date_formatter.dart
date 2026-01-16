class DateFormatter {
	static String timeAgo(DateTime date) {
		final now = DateTime.now();
		final diff = now.difference(date);

		if (diff.inSeconds < 0) {
			final future = date.difference(now);
			if (future.inSeconds < 60) return 'tra poco';
			if (future.inMinutes < 60) return 'fra ${future.inMinutes}m';
			if (future.inHours < 24) return 'fra ${future.inHours}h';
			if (future.inDays < 7) return 'fra ${future.inDays}gg';
			if (future.inDays < 30) return 'fra ${(future.inDays / 7).floor()}sett';
			if (future.inDays < 365) return 'fra ${(future.inDays / 30).floor()}mesi';
			return 'fra ${(future.inDays / 365).floor()}anni';
		}

		if (diff.inSeconds < 60) return 'ora';
		if (diff.inMinutes < 60) return '${diff.inMinutes}m fa';
		if (diff.inHours < 24) return '${diff.inHours}h fa';
		if (diff.inDays < 7) return '${diff.inDays}g fa';
		if (diff.inDays < 30) return '${(diff.inDays / 7).floor()} sett fa';
		if (diff.inDays < 365) return '${(diff.inDays / 30).floor()} mesi fa';
		return '${(diff.inDays / 365).floor()} anni fa';
	}

}