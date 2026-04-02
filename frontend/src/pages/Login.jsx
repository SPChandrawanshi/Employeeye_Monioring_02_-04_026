import { useState } from 'react';
import { useNavigate, useLocation } from 'react-router-dom';
import { Mail, Lock, Eye, EyeOff, Loader2, Shield, Users, User } from 'lucide-react';
import { useAuthStore } from '../store/authStore';
import { useToast } from '../context/ToastContext';
import authService from '../services/authService';
import { getErrorMessage } from '../utils/errorHandler';

export function Login() {
    const navigate = useNavigate();
    const location = useLocation();
    const { login } = useAuthStore();
    const { toast } = useToast();
    const [email, setEmail] = useState('');
    const [password, setPassword] = useState('');
    const [showPassword, setShowPassword] = useState(false);
    const [isLoading, setIsLoading] = useState(false);
    const [error, setError] = useState('');
    const [info, setInfo] = useState('');

    const from = location.state?.from?.pathname || '/';

    const handleForgotPassword = async (e) => {
        e.preventDefault();
        if (!email) {
            toast.error('Please enter your email address first.');
            return;
        }
        try {
            await authService.forgotPassword(email);
            toast.success('If an account exists, a reset link has been sent to your email.');
        } catch (err) {
            toast.error('Failed to process request.');
        }
    };

    const handleQuickLogin = async (role) => {
        setIsLoading(true);
        setError('');
        try {
            const email = `${role.toLowerCase()}@example.com`;
            const password = '123456';
            await login(email, password);
            navigate(`/${role.toLowerCase()}`, { replace: true });
        } catch (err) {
            setError(getErrorMessage(err));
        } finally {
            setIsLoading(false);
        }
    };

    const handleSubmit = async (e) => {
        e.preventDefault();
        setError('');
        setIsLoading(true);

        try {
            const data = await login(email, password);
            const rolePath = data.user.role.toLowerCase();
            navigate(`/${rolePath}`, { replace: true });
        } catch (err) {
            setError(getErrorMessage(err));
        } finally {
            setIsLoading(false);
        }
    };

    return (
        <div className="min-h-screen w-full flex items-center justify-center bg-slate-50 dark:bg-slate-950 p-3">
            <div className="w-full max-w-sm space-y-4">
                {/* Header */}
                <div className="text-center">
                    <h1 className="text-2xl font-black tracking-tight bg-gradient-to-r from-primary-600 via-primary-400 to-primary-600 bg-[length:200%_auto] animate-gradient-x bg-clip-text text-transparent leading-tight">
                        Employee Performance Software
                    </h1>
                    <span className="text-sm font-bold text-slate-400">DSP Consultants</span>
                    <div className="h-1 w-16 bg-primary-600 mt-2 rounded-full mx-auto opacity-30"></div>
                    <p className="text-slate-400 font-semibold tracking-wide uppercase text-[10px] mt-2">Sign in to your portal</p>
                </div>

                {/* Form Card */}
                <div className="bg-white dark:bg-slate-900 p-5 rounded-2xl shadow-lg shadow-slate-200/50 dark:shadow-none border border-slate-100 dark:border-slate-800">
                    <form onSubmit={handleSubmit} className="space-y-4">
                        <div>
                            <label className="block text-xs font-medium text-slate-600 dark:text-slate-300 mb-1">Email Address</label>
                            <div className="relative">
                                <Mail className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={16} />
                                <input
                                    type="email"
                                    required
                                    value={email}
                                    onChange={(e) => setEmail(e.target.value)}
                                    className="block w-full rounded-xl border border-slate-200 bg-slate-50 py-2.5 pl-9 pr-3 text-sm focus:border-primary-500 focus:ring-2 focus:ring-primary-500/20 outline-none transition-all dark:bg-slate-800 dark:border-slate-700 dark:text-white"
                                    placeholder="name@company.com"
                                />
                            </div>
                        </div>

                        <div>
                            <div className="flex items-center justify-between mb-1">
                                <label className="block text-xs font-medium text-slate-600 dark:text-slate-300">Password</label>
                                <button
                                    type="button"
                                    onClick={handleForgotPassword}
                                    className="text-[10px] font-semibold text-primary-600 hover:text-primary-700"
                                >
                                    Forgot Password?
                                </button>
                            </div>
                            <div className="relative">
                                <Lock className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={16} />
                                <input
                                    type={showPassword ? "text" : "password"}
                                    required
                                    value={password}
                                    onChange={(e) => setPassword(e.target.value)}
                                    className="block w-full rounded-xl border border-slate-200 bg-slate-50 py-2.5 pl-9 pr-10 text-sm focus:border-primary-500 focus:ring-2 focus:ring-primary-500/20 outline-none transition-all dark:bg-slate-800 dark:border-slate-700 dark:text-white"
                                    placeholder="••••••••"
                                />
                                <button
                                    type="button"
                                    onClick={() => setShowPassword(!showPassword)}
                                    className="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 dark:hover:text-slate-300"
                                >
                                    {showPassword ? <EyeOff size={16} /> : <Eye size={16} />}
                                </button>
                            </div>
                        </div>

                        {error && (
                            <div className="rounded-lg bg-red-50 p-3 text-xs text-red-600 dark:bg-red-900/20 dark:text-red-400 border border-red-100 dark:border-red-900/30">
                                {error}
                            </div>
                        )}

                        {info && (
                            <div className="rounded-lg bg-emerald-50 p-3 text-xs text-emerald-600 dark:bg-emerald-900/20 dark:text-emerald-400 border border-emerald-100 dark:border-emerald-900/30">
                                {info}
                            </div>
                        )}

                        <button
                            type="submit"
                            disabled={isLoading}
                            className="relative flex w-full justify-center rounded-xl bg-primary-600 py-2.5 px-4 text-sm font-bold text-white shadow-md shadow-primary-500/25 hover:bg-primary-700 focus:outline-none focus:ring-2 focus:ring-primary-500 focus:ring-offset-2 transition-all active:scale-[0.98] disabled:opacity-70 disabled:cursor-not-allowed"
                        >
                            {isLoading ? (
                                <Loader2 className="animate-spin" size={18} />
                            ) : (
                                'Sign In'
                            )}
                        </button>
                    </form>

                    {/* Divider */}
                    <div className="relative my-4">
                        <div className="absolute inset-0 flex items-center">
                            <div className="w-full border-t border-slate-200 dark:border-slate-800"></div>
                        </div>
                        <div className="relative flex justify-center text-[10px] uppercase">
                            <span className="bg-white px-2 text-slate-400 dark:bg-slate-900 font-bold">Quick Demo Access</span>
                        </div>
                    </div>

                    {/* Quick Login Buttons */}
                    <div className="grid grid-cols-3 gap-2">
                        <button
                            onClick={() => handleQuickLogin('Admin')}
                            className="flex flex-col items-center gap-1.5 rounded-xl border border-slate-100 p-2.5 text-center transition-all hover:bg-primary-50 hover:border-primary-200 dark:border-slate-800 dark:hover:bg-primary-900/20 dark:hover:border-primary-800 group"
                        >
                            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-primary-100 text-primary-600 dark:bg-primary-900/40 dark:text-primary-400 transition-transform group-hover:scale-110">
                                <Shield size={16} />
                            </div>
                            <span className="text-[9px] font-black uppercase text-slate-500 dark:text-slate-400 group-hover:text-primary-600">Admin</span>
                        </button>

                        <button
                            onClick={() => handleQuickLogin('Manager')}
                            className="flex flex-col items-center gap-1.5 rounded-xl border border-slate-100 p-2.5 text-center transition-all hover:bg-emerald-50 hover:border-emerald-200 dark:border-slate-800 dark:hover:bg-emerald-900/20 dark:hover:border-emerald-800 group"
                        >
                            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-emerald-100 text-emerald-600 dark:bg-emerald-900/40 dark:text-emerald-400 transition-transform group-hover:scale-110">
                                <Users size={16} />
                            </div>
                            <span className="text-[9px] font-black uppercase text-slate-500 dark:text-slate-400 group-hover:text-emerald-600">Manager</span>
                        </button>

                        <button
                            onClick={() => handleQuickLogin('Employee')}
                            className="flex flex-col items-center gap-1.5 rounded-xl border border-slate-100 p-2.5 text-center transition-all hover:bg-amber-50 hover:border-amber-200 dark:border-slate-800 dark:hover:bg-amber-900/20 dark:hover:border-amber-800 group"
                        >
                            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-amber-100 text-amber-600 dark:bg-amber-900/40 dark:text-amber-400 transition-transform group-hover:scale-110">
                                <User size={16} />
                            </div>
                            <span className="text-[9px] font-black uppercase text-slate-500 dark:text-slate-400 group-hover:text-amber-600">Employee</span>
                        </button>
                    </div>
                </div>
            </div>
        </div>
    );
}
