# Expense Tracker with Riverpod

## About
A Flutter expense tracker where users can add, edit, filter and delete
expenses. Riverpod manages the state, totals and category filter through an
in-memory repository, using a feature-first folder structure. No backend or
extra packages are used.


## Widgets and Concepts Used
**Riverpod:** ProviderScope, Provider (dependency injection of the repository),
AsyncNotifierProvider, NotifierProvider, derived providers, AsyncValue
(loading / data / error), ConsumerWidget, ConsumerStatefulWidget,
ref.watch, ref.read, ref.invalidate, immutable state updates

**Flutter:** Form, TextFormField, TextEditingController, validators,
DropdownButtonFormField, showDatePicker, FilterChip, ListView.builder,
Dismissible, AlertDialog, SnackBar, ExpansionTile, LinearProgressIndicator

**Architecture:** repository pattern, feature-first folders
(models / data / providers / presentation), immutable models with copyWith
