<?php

namespace App\Http\Requests\Frontend;

use Illuminate\Foundation\Http\FormRequest;

class SignUpRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     *
     * @return bool
     */
    public function authorize()
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        $rules = [
            'first_name' => ['required', 'string','min:2', 'max:100'],
            'last_name' => ['required', 'string','min:2', 'max:100'],
            'email' => ['required', 'string', 'email', 'max:255', 'unique:users'],
            'password' => ['required', 'string', 'min:6'],
            'role' => ['required', 'in:2,3'], // 2=instructor, 3=student
        ];

        // If role is student, category_id is required
        if (request()->input('role') == 3) {
            $rules['category_id'] = ['required', 'exists:categories,id'];
        }

        if(!is_null(request()->input('mobile_number')) || !is_null(request()->input('area_code'))){
            $rules['area_code'] = 'required';
            $rules['mobile_number'] = 'bail|numeric|unique:users';
        }

        return $rules;
    }

    /**
     * Get custom messages for validator errors.
     *
     * @return array
     */
    public function messages()
    {
        return [
            'role.required' => 'Please select your role.',
            'role.in' => 'Please select a valid role.',
            'category_id.required' => 'Please select a course category.',
            'category_id.exists' => 'The selected category is invalid.',
        ];
    }
}
