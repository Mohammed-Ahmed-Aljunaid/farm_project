<?php

namespace App\Policies;

use App\Models\Order;
use App\Models\User;
use Illuminate\Auth\Access\Response;

class OrderPolicy
{
    /**
     * Determine whether the user can view any models.
     */
    public function viewAny(User $user): bool
    {
        return true; // الجميع يمكنهم عرض الطلبات (مع فلترة في Controller)
    }

    /**
     * Determine whether the user can view the model.
     */
    public function view(User $user, Order $order): bool
    {
        // المشتري أو البائع أو المسؤول
        return $user->id === $order->buyer_id 
            || $user->id === $order->product->seller_id 
            || $user->role === 'admin';
    }

    /**
     * Determine whether the user can create models.
     */
    public function create(User $user): bool
    {
        // المشترين فقط
        return $user->role === 'buyer' || $user->role === 'admin';
    }

    /**
     * Determine whether the user can update the model.
     */
    public function update(User $user, Order $order): bool
    {
        // البائع أو المسؤول
        return $user->id === $order->product->seller_id || $user->role === 'admin';
    }

    /**
     * Determine whether the user can delete the model.
     */
    public function delete(User $user, Order $order): bool
    {
        // المسؤول فقط
        return $user->role === 'admin';
    }

    /**
     * Determine whether the user can cancel the order.
     */
    public function cancel(User $user, Order $order): bool
    {
        // المشتري أو المسؤول
        return $user->id === $order->buyer_id ||
        $user->id === $order->product->seller_id 
        || $user->role === 'admin';
    }

    /**
     * Determine whether the user can confirm the order.
     */
    public function confirm(User $user, Order $order): bool
    {
        // البائع أو المسؤول
        return $user->id === $order->product->seller_id || $user->role === 'admin';
    }
}

