<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Notification;
use Illuminate\Http\Request;


class NotificationController extends Controller
{
    public function index(Request $request)
    {
        $query = Notification::where('user_id', $request->user()->id);

        // Filter by is_read
        if ($request->has('is_read')) {
            $query->where('is_read', $request->boolean('is_read'));
        }

        // Filter by type
        if ($request->has('type') && $request->type != '') {
            $query->where('type', $request->type);
        }

        // Sort
        $sortBy = $request->get('sort', 'created_at');
        $sortOrder = $request->get('order', 'desc');
        $query->orderBy($sortBy, $sortOrder);

        $notifications = $query->paginate(20);

        return response()->json($notifications);
    }

    public function update(Request $request, $id)
    {
        // Mark as read
        $notification = Notification::where('user_id', $request->user()->id)->findOrFail($id);
        
        if ($request->has('is_read')) {
            $notification->update(['is_read' => $request->boolean('is_read')]);
        }

        return response()->json(['message' => 'Updated successfully', 'data' => $notification]);
    }

    /**
     * Display the specified notification.
     */
    public function show(Request $request, $id)
    {
        $notification = Notification::where('user_id', $request->user()->id)->findOrFail($id);
        return response()->json($notification);
    }

    /**
     * Remove the specified notification.
     */
    public function destroy(Request $request, $id)
    {
        $notification = Notification::where('user_id', $request->user()->id)->findOrFail($id);
        $notification->delete();
        return response()->json(['message' => 'Notification deleted successfully']);
    }
    
    // Usually notifications are created by system events, but here's a helper if needed by Admin
    public function store(Request $request)
    {
         if ($request->user()->role !== 'admin') {
             return response()->json(['message' => 'Unauthorized'], 403);
         }

        $validated = $request->validate([
            'user_id' => 'required|exists:users,id',
            'title' => 'required|string',
            'body' => 'required|string',
            'type' => 'nullable|string',
            'data' => 'nullable|array'
        ]);

        $notification = Notification::create($validated);
        return response()->json(['message' => 'Notification sent', 'data' => $notification], 201);
    }

    /**
     * Mark all notifications as read for the current user
     */
    public function markAllRead(Request $request)
    {
        Notification::where('user_id', $request->user()->id)
            ->where('is_read', false)
            ->update(['is_read' => true]);

        return response()->json(['message' => 'All notifications marked as read']);
    }
}
