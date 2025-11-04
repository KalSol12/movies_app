import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moviesapp/utils/utils.dart';

// Callback type for selection
typedef OnSortSelected = void Function(Sorting);

class SortPicker extends ConsumerStatefulWidget {
  final OnSortSelected onSortSelected;
  final bool useSliver;

  const SortPicker({
    super.key,
    required this.onSortSelected,
    required this.useSliver,
  });

  @override
  ConsumerState<SortPicker> createState() => _SortPickerState();
}

class _SortPickerState extends ConsumerState<SortPicker> {
  Sorting selectedSort = Sorting.aToz;

  @override
  Widget build(BuildContext context) {
    // ✅ Use sliver if required
    if (widget.useSliver) {
      return SliverToBoxAdapter(child: _buildRow(context));
    } else {
      return _buildRow(context);
    }
  }

  // 🧩 Main row with text + dropdown
  Widget _buildRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          const Spacer(),
          Text(
            selectedSort.name,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontSize: 16,
                ),
          ),
          const SizedBox(width: 16),

          // 🔽 Dropdown menu
          PopupMenuButton<Sorting>(
            icon: const Icon(
              Icons.arrow_drop_down,
              color: Colors.white,
            ),
            onSelected: (Sorting value) {
              setState(() => selectedSort = value);
              widget.onSortSelected(value);
            },
            itemBuilder: (BuildContext context) {
              return Sorting.values
                  .mapIndexed<PopupMenuItem<Sorting>>(
                      (int index, Sorting sort) {
                return CheckedPopupMenuItem<Sorting>(
                  checked: selectedSort == sort,
                  value: sort,
                  child: Text(sort.name),
                );
              }).toList();
            },
          ),
        ],
      ),
    );
  }
}
