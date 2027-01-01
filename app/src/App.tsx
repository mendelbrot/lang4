import { Route, Routes } from 'react-router'
import { AmbientBackground } from './components/AmbientBackground'
import { GlobalNavFab } from './components/GlobalNavFab'
import { EditorFabs } from './components/EditorFabs'
import { LandingPage } from './features/landing/LandingPage'
import { ContentPage } from './features/pages/ContentPage'
import { SearchPage } from './features/search/SearchPage'
import { ExploreRootPage } from './features/explore/ExploreRootPage'
import { ExploreCategoryPage } from './features/explore/ExploreCategoryPage'
import { ExploreGroupPage } from './features/explore/ExploreGroupPage'
import { ExploreWordPage } from './features/explore/ExploreWordPage'
import { ExportPage } from './features/export/ExportPage'
import { SignInPage } from './features/auth/SignInPage'
import { EditCategoryPage } from './features/edit/EditCategoryPage'
import { EditGroupPage } from './features/edit/EditGroupPage'
import { EditWordPage } from './features/edit/EditWordPage'
import { EditExamplePage } from './features/edit/EditExamplePage'
import { EditPagePage } from './features/edit/EditPagePage'
import { EditPhonemesPage } from './features/edit/EditPhonemesPage'

export default function App() {
  return (
    <>
      <AmbientBackground />
      <div className="relative z-10">
        <Routes>
          <Route path="/" element={<LandingPage />} />
          <Route path="/page/:slug" element={<ContentPage />} />
          <Route path="/search" element={<SearchPage />} />
          <Route path="/explore" element={<ExploreRootPage />} />
          <Route path="/explore/category/:slug" element={<ExploreCategoryPage />} />
          <Route path="/explore/group/:slug" element={<ExploreGroupPage />} />
          <Route path="/explore/word/:wordKey" element={<ExploreWordPage />} />
          <Route path="/export" element={<ExportPage />} />
          <Route path="/signin" element={<SignInPage />} />
          <Route path="/edit/category/:id" element={<EditCategoryPage />} />
          <Route path="/edit/group/:id" element={<EditGroupPage />} />
          <Route path="/edit/word/:id" element={<EditWordPage />} />
          <Route path="/edit/example/:id" element={<EditExamplePage />} />
          <Route path="/edit/page/:id" element={<EditPagePage />} />
          <Route path="/edit/phonemes" element={<EditPhonemesPage />} />
        </Routes>
      </div>
      <GlobalNavFab />
      <EditorFabs />
    </>
  )
}
