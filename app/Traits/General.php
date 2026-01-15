<?php


namespace App\Traits;


trait General
{
    private function controlRedirection($request, $route, $model){
        switch ($request) {
            case $request->has('save_and_add'):
                toastrMessage('success', trans('message.created', ['title' => $model]));
                return redirect()->back();
                break;

            case $request->has('save'):
                toastrMessage('success', trans('message.created', ['title' => $model]));
                return redirect()->route($route.'.index');
                break;

            case $request->has('update'):
                toastrMessage('success', trans('message.updated', ['title' => $model]));
                return redirect()->route($route.'.index');
                break;

            default :
                toastrMessage('success', trans('message.created', ['title' => $model]));
                return redirect()->route($route.'.index');
        }
    }

    private function showToastrMessage($type, $message)
    {
        session()->flash('toastr', [
            'type' => $type,
            'message' => $message,
            'options' => ['progressBar' => true, 'closeButton' => true, 'positionClass' => 'toast-bottom-right']
        ]);
    }
}
