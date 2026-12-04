import { buttonVariants } from '@/components/ui/button';
import { cn } from '@/lib/utils';

import laravel from '../../images/laravel.svg';

interface Props {
    laravelVersion: string;
}

const docs = 'https://laravel.com/rust/docs';

export default function Welcome({ laravelVersion }: Props) {
    return (
        <div className="flex min-h-screen items-center justify-center bg-background px-6 text-foreground">
            <main className="flex max-w-xl flex-col items-center gap-6 text-center">
                <img src={laravel} alt="Laravel" className="h-12 w-auto" />

                <div className="flex flex-col gap-3">
                    <p className="text-sm font-medium text-muted-foreground">Laravel for Rust v{laravelVersion}</p>
                    <h1 className="text-4xl font-semibold tracking-tight sm:text-5xl">Laravel for Rust Starter</h1>
                    <p className="text-pretty text-base leading-7 text-muted-foreground">
                        Inertia, React, TypeScript, Tailwind CSS, and shadcn/ui are configured and ready for your next
                        feature.
                    </p>
                </div>

                <div className="flex items-center gap-3">
                    <a
                        href={docs}
                        target="_blank"
                        rel="noreferrer"
                        className={cn(buttonVariants({ variant: 'default', size: 'lg' }))}
                    >
                        Documentation
                    </a>
                </div>
            </main>
        </div>
    );
}
